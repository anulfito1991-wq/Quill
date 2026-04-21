import Foundation
import Observation
import SwiftUI

@Observable
final class GameViewModel {
    let pack: WordPack
    private(set) var puzzle: WordSearchPuzzle
    private(set) var foundWordIDs: Set<UUID> = []
    private(set) var foundCells: Set<GridPosition> = []
    private(set) var hintedCells: Set<GridPosition> = []
    var selection: [GridPosition] = []
    var lastAcceptedWord: String?

    static let wordsPerPuzzle = 10
    let seed: UInt64?

    init(pack: WordPack, gridSize: Int = 10, seed: UInt64? = nil) {
        self.pack = pack
        self.seed = seed
        let words = Self.sampleWords(from: pack, seed: seed)
        self.puzzle = PuzzleGenerator.generate(
            words: words,
            size: gridSize,
            theme: pack.name,
            seed: seed
        )
    }

    private static func sampleWords(from pack: WordPack, seed: UInt64?) -> [String] {
        let target = min(wordsPerPuzzle, pack.words.count)
        if let seed {
            var rng: any RandomNumberGenerator = SeededGenerator(seed: seed)
            return Array(pack.words.shuffled(using: &rng).prefix(target))
        }
        return Array(pack.words.shuffled().prefix(target))
    }

    var wordsRemaining: [PlacedWord] {
        puzzle.placedWords.filter { !foundWordIDs.contains($0.id) }
    }

    var isComplete: Bool {
        !puzzle.placedWords.isEmpty && foundWordIDs.count == puzzle.placedWords.count
    }

    func beginSelection(at position: GridPosition) {
        selection = [position]
        Haptics.soft()
    }

    func extendSelection(to position: GridPosition) {
        guard let start = selection.first else {
            selection = [position]
            return
        }
        let previous = selection
        selection = line(from: start, to: position) ?? [start]
        if selection.last != previous.last {
            Haptics.tick()
        }
    }

    func commitSelection() {
        defer { selection = [] }
        guard !selection.isEmpty else { return }
        let chars = selection.map { puzzle.grid[$0.row][$0.col] }
        let candidate = String(chars)
        let reversed = String(candidate.reversed())

        for placed in puzzle.placedWords where !foundWordIDs.contains(placed.id) {
            if placed.word == candidate || placed.word == reversed {
                let positions = Set(placed.positions)
                if positions == Set(selection) {
                    foundWordIDs.insert(placed.id)
                    foundCells.formUnion(positions)
                    lastAcceptedWord = placed.word
                    if isComplete {
                        Haptics.win()
                    } else {
                        Haptics.success()
                    }
                    return
                }
            }
        }
    }

    @discardableResult
    func revealHint() -> PlacedWord? {
        guard let target = wordsRemaining.randomElement() else { return nil }
        hintedCells.insert(target.positions[0])
        Haptics.soft()
        return target
    }

    func cancelSelection() {
        selection = []
    }

    /// Generate a new puzzle. Daily puzzles (seeded) replay the same grid, so restart returns the same puzzle.
    /// Non-daily packs reshuffle the word pool each restart for variety.
    func restart() {
        let words = Self.sampleWords(from: pack, seed: seed)
        puzzle = PuzzleGenerator.generate(
            words: words,
            size: puzzle.size,
            theme: pack.name,
            seed: seed
        )
        foundWordIDs = []
        foundCells = []
        hintedCells = []
        selection = []
        lastAcceptedWord = nil
    }

    private func line(from a: GridPosition, to b: GridPosition) -> [GridPosition]? {
        let dr = b.row - a.row
        let dc = b.col - a.col
        let absDr = abs(dr)
        let absDc = abs(dc)
        let valid = dr == 0 || dc == 0 || absDr == absDc
        guard valid else { return nil }
        let steps = max(absDr, absDc)
        if steps == 0 { return [a] }
        let stepR = dr == 0 ? 0 : dr / absDr
        let stepC = dc == 0 ? 0 : dc / absDc
        return (0...steps).map { i in
            GridPosition(row: a.row + stepR * i, col: a.col + stepC * i)
        }
    }
}
