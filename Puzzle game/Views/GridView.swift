import SwiftUI

struct GridView: View {
    @Bindable var model: GameViewModel

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let side = min(size.width, size.height)
            let cellSide = side / CGFloat(model.puzzle.size)
            let selectedSet = Set(model.selection)

            ZStack(alignment: .topLeading) {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Brand.gridBackground)
                    .frame(width: side, height: side)

                foundWordTrails(cellSide: cellSide)

                if model.selection.count >= 2,
                   let first = model.selection.first,
                   let last = model.selection.last {
                    Capsule()
                        .fill(Brand.selectionTrail)
                        .frame(width: capsuleLength(first: first, last: last, cellSide: cellSide),
                               height: cellSide * 0.82)
                        .rotationEffect(angle(first: first, last: last))
                        .position(
                            x: (center(of: first, cellSide: cellSide).x + center(of: last, cellSide: cellSide).x) / 2,
                            y: (center(of: first, cellSide: cellSide).y + center(of: last, cellSide: cellSide).y) / 2
                        )
                }

                ForEach(0..<model.puzzle.size, id: \.self) { row in
                    ForEach(0..<model.puzzle.size, id: \.self) { col in
                        let pos = GridPosition(row: row, col: col)
                        let isSelected = selectedSet.contains(pos)
                        let isFound = model.foundCells.contains(pos)
                        let isHinted = model.hintedCells.contains(pos) && !isFound
                        Text(String(model.puzzle.grid[row][col]))
                            .font(.system(size: cellSide * 0.5, weight: .semibold, design: .serif))
                            .foregroundStyle(
                                isSelected ? Color.white :
                                isHinted ? Brand.hintRing :
                                isFound ? Brand.accent : Brand.ink
                            )
                            .frame(width: cellSide, height: cellSide)
                            .background(
                                Group {
                                    if isHinted {
                                        Circle().stroke(Brand.hintRing, lineWidth: 2).padding(3)
                                    }
                                }
                            )
                            .position(
                                x: CGFloat(col) * cellSide + cellSide / 2,
                                y: CGFloat(row) * cellSide + cellSide / 2
                            )
                    }
                }
            }
            .frame(width: side, height: side)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        guard let pos = cellAt(point: value.location, cellSide: cellSide) else { return }
                        if model.selection.isEmpty {
                            model.beginSelection(at: pos)
                        } else {
                            model.extendSelection(to: pos)
                        }
                    }
                    .onEnded { _ in
                        model.commitSelection()
                    }
            )
        }
        .aspectRatio(1, contentMode: .fit)
    }

    @ViewBuilder
    private func foundWordTrails(cellSide: CGFloat) -> some View {
        ForEach(model.puzzle.placedWords.filter { model.foundWordIDs.contains($0.id) }) { word in
            let first = word.positions.first!
            let last = word.positions.last!
            Capsule()
                .fill(Brand.foundTrail)
                .frame(width: capsuleLength(first: first, last: last, cellSide: cellSide),
                       height: cellSide * 0.82)
                .rotationEffect(angle(first: first, last: last))
                .position(
                    x: (center(of: first, cellSide: cellSide).x + center(of: last, cellSide: cellSide).x) / 2,
                    y: (center(of: first, cellSide: cellSide).y + center(of: last, cellSide: cellSide).y) / 2
                )
        }
    }

    private func center(of pos: GridPosition, cellSide: CGFloat) -> CGPoint {
        CGPoint(x: CGFloat(pos.col) * cellSide + cellSide / 2,
                y: CGFloat(pos.row) * cellSide + cellSide / 2)
    }

    private func capsuleLength(first: GridPosition, last: GridPosition, cellSide: CGFloat) -> CGFloat {
        let a = center(of: first, cellSide: cellSide)
        let b = center(of: last, cellSide: cellSide)
        let dx = b.x - a.x
        let dy = b.y - a.y
        return sqrt(dx * dx + dy * dy) + cellSide * 0.82
    }

    private func angle(first: GridPosition, last: GridPosition) -> Angle {
        let a = center(of: first, cellSide: 1)
        let b = center(of: last, cellSide: 1)
        return .radians(atan2(b.y - a.y, b.x - a.x))
    }

    private func cellAt(point: CGPoint, cellSide: CGFloat) -> GridPosition? {
        let col = Int(point.x / cellSide)
        let row = Int(point.y / cellSide)
        guard row >= 0, row < model.puzzle.size, col >= 0, col < model.puzzle.size else { return nil }
        return GridPosition(row: row, col: col)
    }
}
