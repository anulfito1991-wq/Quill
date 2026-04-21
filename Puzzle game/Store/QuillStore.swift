import Foundation
import StoreKit
import Observation

@Observable
@MainActor
final class QuillStore {
    static let weeklyID = "com.anulfito.quill.plus.weekly"
    static let annualID = "com.anulfito.quill.plus.annual"
    static let productIDs: Set<String> = [weeklyID, annualID]

    private(set) var weekly: Product?
    private(set) var annual: Product?
    private(set) var plusIsActive: Bool = false
    private(set) var isLoading: Bool = false
    private(set) var loadError: String?
    private(set) var purchaseInFlight: String?

    init() {
        Task { [weak self] in
            for await update in Transaction.updates {
                await self?.handle(update)
            }
        }
    }

    func bootstrap() async {
        isLoading = true
        defer { isLoading = false }
        await refreshProducts()
        await refreshEntitlement()
    }

    func refreshProducts() async {
        do {
            let products = try await Product.products(for: Self.productIDs)
            weekly = products.first { $0.id == Self.weeklyID }
            annual = products.first { $0.id == Self.annualID }
            loadError = nil
        } catch {
            loadError = error.localizedDescription
        }
    }

    func refreshEntitlement() async {
        var active = false
        for await result in Transaction.currentEntitlements {
            guard case .verified(let transaction) = result else { continue }
            guard Self.productIDs.contains(transaction.productID) else { continue }
            if transaction.revocationDate != nil { continue }
            if let exp = transaction.expirationDate, exp <= .now { continue }
            active = true
            break
        }
        plusIsActive = active
    }

    @discardableResult
    func purchase(_ product: Product) async -> PurchaseOutcome {
        purchaseInFlight = product.id
        defer { purchaseInFlight = nil }
        do {
            let result = try await product.purchase()
            switch result {
            case .success(let verification):
                if case .verified(let transaction) = verification {
                    await transaction.finish()
                    await refreshEntitlement()
                    return .success
                }
                return .failed("Transaction could not be verified.")
            case .userCancelled:
                return .cancelled
            case .pending:
                return .pending
            @unknown default:
                return .failed("Unknown purchase result.")
            }
        } catch {
            return .failed(error.localizedDescription)
        }
    }

    func restore() async {
        do {
            try await AppStore.sync()
        } catch {
            loadError = error.localizedDescription
        }
        await refreshEntitlement()
    }

    private func handle(_ result: VerificationResult<Transaction>) async {
        if case .verified(let transaction) = result {
            await transaction.finish()
        }
        await refreshEntitlement()
    }
}

enum PurchaseOutcome: Equatable {
    case success
    case cancelled
    case pending
    case failed(String)
}

extension Product {
    /// Price string including trial note if available.
    var quillPriceLine: String {
        if let intro = subscription?.introductoryOffer, intro.paymentMode == .freeTrial {
            let days = intro.period.approximateDays
            return "\(days)-day free trial, then \(displayPrice)/\(periodSuffix)"
        }
        return "\(displayPrice)/\(periodSuffix)"
    }

    var periodSuffix: String {
        guard let unit = subscription?.subscriptionPeriod.unit else { return "" }
        switch unit {
        case .day:   return "day"
        case .week:  return "week"
        case .month: return "month"
        case .year:  return "year"
        @unknown default: return ""
        }
    }
}

private extension Product.SubscriptionPeriod {
    var approximateDays: Int {
        switch unit {
        case .day:   return value
        case .week:  return value * 7
        case .month: return value * 30
        case .year:  return value * 365
        @unknown default: return value
        }
    }
}
