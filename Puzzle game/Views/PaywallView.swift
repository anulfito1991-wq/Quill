import SwiftUI
import StoreKit

struct PaywallView: View {
    @Environment(QuillStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    @State private var selectedID: String = QuillStore.annualID
    @State private var purchaseError: String?
    @State private var showSuccess = false

    private var selectedProduct: Product? {
        selectedID == QuillStore.annualID ? store.annual : store.weekly
    }

    var body: some View {
        ZStack {
            Brand.pageBackground.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 24) {
                    header
                    benefits
                    planSelection
                    primaryCTA
                    footerLinks
                }
                .padding(.horizontal, 24)
                .padding(.top, 24)
                .padding(.bottom, 40)
            }
        }
        .overlay(alignment: .topTrailing) {
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.title)
                    .symbolRenderingMode(.hierarchical)
                    .foregroundStyle(Brand.muted)
            }
            .padding(.top, 14)
            .padding(.trailing, 18)
        }
        .alert("Purchase issue", isPresented: .constant(purchaseError != nil), presenting: purchaseError) { _ in
            Button("OK") { purchaseError = nil }
        } message: { msg in
            Text(msg)
        }
        .onChange(of: store.plusIsActive) { _, active in
            if active { showSuccess = true }
        }
        .alert("Welcome to Quill Plus", isPresented: $showSuccess) {
            Button("Start playing") { dismiss() }
        } message: {
            Text("All themed packs and unlimited hints are unlocked. Thanks for supporting a solo dev.")
        }
    }

    private var header: some View {
        VStack(spacing: 10) {
            Image(systemName: "sparkles")
                .font(.system(size: 40, weight: .semibold))
                .foregroundStyle(Brand.accent)
            Text("Quill Plus")
                .font(.largeTitle.bold())
                .foregroundStyle(Brand.ink)
            Text("Unlock every pack. Unlimited hints. Support a one-person shop.")
                .font(.callout)
                .multilineTextAlignment(.center)
                .foregroundStyle(Brand.muted)
                .padding(.horizontal)
        }
        .padding(.top, 8)
    }

    private var benefits: some View {
        VStack(alignment: .leading, spacing: 14) {
            benefitRow(icon: "square.grid.3x3.fill",  text: "All 8 themed packs (Countries, Space, Music, Sports + more to come)")
            benefitRow(icon: "lightbulb.fill",        text: "Unlimited hints, every day")
            benefitRow(icon: "calendar.badge.clock",  text: "Full daily-puzzle history, replayable")
            benefitRow(icon: "hand.raised.fill",      text: "Privacy-first: no tracking, no data collection")
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Brand.elevatedSurface, in: RoundedRectangle(cornerRadius: 16))
    }

    private func benefitRow(icon: String, text: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(Brand.accent)
                .font(.system(size: 18, weight: .semibold))
                .frame(width: 24)
            Text(text)
                .foregroundStyle(Brand.ink)
                .font(.subheadline)
            Spacer(minLength: 0)
        }
    }

    private var planSelection: some View {
        VStack(spacing: 12) {
            if let annual = store.annual {
                planCard(product: annual,
                         title: "Annual",
                         badge: savingsBadge(),
                         isSelected: selectedID == annual.id)
                    .onTapGesture { selectedID = annual.id }
            }
            if let weekly = store.weekly {
                planCard(product: weekly,
                         title: "Weekly",
                         badge: nil,
                         isSelected: selectedID == weekly.id)
                    .onTapGesture { selectedID = weekly.id }
            }
            if store.weekly == nil && store.annual == nil {
                if DemoMode.desiredState == .paywall {
                    demoPlanCards
                } else {
                    loadingOrError
                }
            }
        }
    }

    /// Screenshot-friendly fallback when StoreKit products aren't loaded.
    private var demoPlanCards: some View {
        VStack(spacing: 12) {
            mockPlanCard(title: "Annual",
                         priceLine: "3-day free trial, then $19.99/year",
                         price: "$19.99",
                         badge: "Save 87%",
                         isSelected: true)
            mockPlanCard(title: "Weekly",
                         priceLine: "3-day free trial, then $2.99/week",
                         price: "$2.99",
                         badge: nil,
                         isSelected: false)
        }
    }

    private func mockPlanCard(title: String, priceLine: String, price: String, badge: String?, isSelected: Bool) -> some View {
        HStack(alignment: .center, spacing: 12) {
            ZStack {
                Circle()
                    .stroke(isSelected ? Brand.accent : Brand.muted.opacity(0.5), lineWidth: 2)
                    .frame(width: 22, height: 22)
                if isSelected {
                    Circle().fill(Brand.accent).frame(width: 12, height: 12)
                }
            }
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 8) {
                    Text(title).font(.headline).foregroundStyle(Brand.ink)
                    if let badge {
                        Text(badge)
                            .font(.caption2.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 7).padding(.vertical, 3)
                            .background(Brand.accent, in: Capsule())
                    }
                }
                Text(priceLine).font(.footnote).foregroundStyle(Brand.muted)
            }
            Spacer()
            Text(price).font(.headline.monospacedDigit()).foregroundStyle(Brand.ink)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Brand.elevatedSurface)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(isSelected ? Brand.accent : Color.clear, lineWidth: 2)
                )
        )
    }

    private func planCard(product: Product, title: String, badge: String?, isSelected: Bool) -> some View {
        HStack(alignment: .center, spacing: 12) {
            ZStack {
                Circle()
                    .stroke(isSelected ? Brand.accent : Brand.muted.opacity(0.5), lineWidth: 2)
                    .frame(width: 22, height: 22)
                if isSelected {
                    Circle().fill(Brand.accent).frame(width: 12, height: 12)
                }
            }
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 8) {
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(Brand.ink)
                    if let badge {
                        Text(badge)
                            .font(.caption2.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 7)
                            .padding(.vertical, 3)
                            .background(Brand.accent, in: Capsule())
                    }
                }
                Text(product.quillPriceLine)
                    .font(.footnote)
                    .foregroundStyle(Brand.muted)
            }
            Spacer()
            Text(product.displayPrice)
                .font(.headline.monospacedDigit())
                .foregroundStyle(Brand.ink)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Brand.elevatedSurface)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(isSelected ? Brand.accent : Color.clear, lineWidth: 2)
                )
        )
    }

    @ViewBuilder
    private var loadingOrError: some View {
        if store.isLoading {
            ProgressView("Loading plans…")
                .tint(Brand.accent)
                .padding()
        } else if let err = store.loadError {
            VStack(spacing: 6) {
                Text("Couldn't load plans")
                    .font(.subheadline.bold())
                    .foregroundStyle(Brand.ink)
                Text(err)
                    .font(.footnote)
                    .foregroundStyle(Brand.muted)
                    .multilineTextAlignment(.center)
                Button("Retry") {
                    Task { await store.refreshProducts() }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        } else {
            Text("Plans unavailable. Make sure the StoreKit configuration file is enabled in the scheme (see README).")
                .font(.footnote)
                .foregroundStyle(Brand.muted)
                .multilineTextAlignment(.center)
                .padding()
        }
    }

    private var primaryCTA: some View {
        VStack(spacing: 10) {
            Button {
                Task { await buy() }
            } label: {
                HStack {
                    if store.purchaseInFlight != nil {
                        ProgressView().tint(.white)
                    } else {
                        Text(ctaTitle)
                            .font(.headline)
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .foregroundStyle(.white)
                .background(
                    ((selectedProduct == nil && DemoMode.desiredState != .paywall) ? Brand.muted : Brand.accent),
                    in: RoundedRectangle(cornerRadius: 14)
                )
            }
            .disabled((selectedProduct == nil && DemoMode.desiredState != .paywall) || store.purchaseInFlight != nil)

            Button("Restore purchases") {
                Task { await store.restore() }
            }
            .font(.footnote)
            .foregroundStyle(Brand.muted)
        }
    }

    private var ctaTitle: String {
        if DemoMode.desiredState == .paywall && selectedProduct == nil {
            return "Start free trial"
        }
        guard let product = selectedProduct else { return "Choose a plan" }
        if let intro = product.subscription?.introductoryOffer, intro.paymentMode == .freeTrial {
            return "Start free trial"
        }
        return "Subscribe for \(product.displayPrice)"
    }

    private var footerLinks: some View {
        VStack(spacing: 6) {
            Text("Auto-renews unless cancelled at least 24h before the period ends.\nManage in Settings → Apple ID → Subscriptions.")
                .font(.caption2)
                .multilineTextAlignment(.center)
                .foregroundStyle(Brand.muted)
            HStack(spacing: 16) {
                Link("Privacy", destination: URL(string: "https://anulfito1991-wq.github.io/Quill/privacy.html")!)
                Link("Support", destination: URL(string: "https://anulfito1991-wq.github.io/Quill/support.html")!)
                Link("Terms (EULA)", destination: URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/")!)
            }
            .font(.caption)
            .foregroundStyle(Brand.accent)
        }
        .padding(.top, 4)
    }

    private func buy() async {
        guard let product = selectedProduct else { return }
        let outcome = await store.purchase(product)
        switch outcome {
        case .success, .cancelled:
            break
        case .pending:
            purchaseError = "Purchase is pending approval (e.g. Ask to Buy)."
        case .failed(let message):
            purchaseError = message
        }
    }

    private func savingsBadge() -> String? {
        guard let weekly = store.weekly, let annual = store.annual else { return nil }
        let weeklyYearly = (weekly.price as NSDecimalNumber).doubleValue * 52.0
        let annualPrice = (annual.price as NSDecimalNumber).doubleValue
        guard weeklyYearly > 0 else { return nil }
        let savings = Int(((weeklyYearly - annualPrice) / weeklyYearly) * 100.0)
        guard savings >= 10 else { return nil }
        return "Save \(savings)%"
    }
}
