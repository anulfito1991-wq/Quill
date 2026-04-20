import Foundation

struct PuzzleGenerator {
    static let alphabet: [Character] = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")

    static func generate(words: [String], size: Int, theme: String, seed: UInt64? = nil) -> WordSearchPuzzle {
        var rng: any RandomNumberGenerator = seed.map { SeededGenerator(seed: $0) } ?? SystemRandomNumberGenerator()

        let prepared = words
            .map { $0.uppercased().filter { $0.isLetter } }
            .filter { !$0.isEmpty && $0.count <= size }
            .sorted { $0.count > $1.count }

        var grid = Array(repeating: Array(repeating: Character(" "), count: size), count: size)
        var placed: [PlacedWord] = []

        for word in prepared {
            if let p = tryPlace(word: word, in: &grid, size: size, rng: &rng) {
                placed.append(p)
            }
        }

        for r in 0..<size {
            for c in 0..<size where grid[r][c] == " " {
                grid[r][c] = alphabet.randomElement(using: &rng)!
            }
        }

        return WordSearchPuzzle(size: size, grid: grid, placedWords: placed, theme: theme)
    }

    private static func tryPlace(
        word: String,
        in grid: inout [[Character]],
        size: Int,
        rng: inout any RandomNumberGenerator
    ) -> PlacedWord? {
        let directions = PlacementDirection.allCases.shuffled(using: &rng)
        let chars = Array(word)
        let maxAttempts = 120

        for direction in directions {
            for _ in 0..<maxAttempts {
                let (dr, dc) = direction.delta
                let endRow = (chars.count - 1) * dr
                let endCol = (chars.count - 1) * dc

                let rowRange = rangeFor(length: size, delta: endRow)
                let colRange = rangeFor(length: size, delta: endCol)
                guard let row = rowRange.randomElement(using: &rng),
                      let col = colRange.randomElement(using: &rng) else { continue }

                var ok = true
                for i in 0..<chars.count {
                    let r = row + dr * i
                    let c = col + dc * i
                    let cell = grid[r][c]
                    if cell != " " && cell != chars[i] { ok = false; break }
                }
                guard ok else { continue }

                for i in 0..<chars.count {
                    grid[row + dr * i][col + dc * i] = chars[i]
                }
                return PlacedWord(word: word, start: GridPosition(row: row, col: col), direction: direction)
            }
        }
        return nil
    }

    private static func rangeFor(length: Int, delta: Int) -> Range<Int> {
        if delta >= 0 { return 0..<(length - delta) }
        return (-delta)..<length
    }
}

struct SeededGenerator: RandomNumberGenerator {
    private var state: UInt64
    init(seed: UInt64) { self.state = seed == 0 ? 0x9E3779B97F4A7C15 : seed }
    mutating func next() -> UInt64 {
        state &+= 0x9E3779B97F4A7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58476D1CE4E5B9
        z = (z ^ (z >> 27)) &* 0x94D049BB133111EB
        return z ^ (z >> 31)
    }
}
