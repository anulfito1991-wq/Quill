import SwiftUI

struct WordListView: View {
    let placed: [PlacedWord]
    let foundIDs: Set<UUID>

    private let columns = [GridItem(.adaptive(minimum: 88), spacing: 8)]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 8) {
            ForEach(placed) { word in
                let isFound = foundIDs.contains(word.id)
                Text(word.word)
                    .font(.callout.weight(.semibold))
                    .monospaced()
                    .foregroundStyle(isFound ? Brand.muted : Brand.ink)
                    .strikethrough(isFound, color: Brand.accent)
                    .padding(.vertical, 6)
                    .padding(.horizontal, 10)
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(isFound ? Brand.foundTrail : Brand.tileBackground)
                    )
                    .animation(.snappy, value: isFound)
            }
        }
    }
}
