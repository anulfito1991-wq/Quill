import Foundation

struct GridPosition: Hashable, Sendable {
    let row: Int
    let col: Int
}

enum PlacementDirection: CaseIterable, Sendable {
    case east, west, south, north
    case southEast, southWest, northEast, northWest

    var delta: (dr: Int, dc: Int) {
        switch self {
        case .east:      return (0, 1)
        case .west:      return (0, -1)
        case .south:     return (1, 0)
        case .north:     return (-1, 0)
        case .southEast: return (1, 1)
        case .southWest: return (1, -1)
        case .northEast: return (-1, 1)
        case .northWest: return (-1, -1)
        }
    }
}

struct PlacedWord: Identifiable, Sendable {
    let id = UUID()
    let word: String
    let start: GridPosition
    let direction: PlacementDirection

    var positions: [GridPosition] {
        let (dr, dc) = direction.delta
        return (0..<word.count).map { i in
            GridPosition(row: start.row + dr * i, col: start.col + dc * i)
        }
    }
}

struct WordSearchPuzzle: Sendable {
    let size: Int
    let grid: [[Character]]
    let placedWords: [PlacedWord]
    let theme: String
}

struct WordPack: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let symbolName: String
    let words: [String]
    let isLocked: Bool

    init(id: String, name: String, symbolName: String, words: [String], isLocked: Bool = false) {
        self.id = id
        self.name = name
        self.symbolName = symbolName
        self.words = words.map { $0.uppercased().filter { $0.isLetter } }
        self.isLocked = isLocked
    }
}
