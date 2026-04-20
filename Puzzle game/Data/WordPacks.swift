import Foundation

enum WordPacks {
    static let animals = WordPack(
        id: "animals",
        name: "Animals",
        symbolName: "pawprint.fill",
        words: ["TIGER", "PANDA", "EAGLE", "SHARK", "KOALA", "OTTER", "HORSE", "ZEBRA", "MOOSE", "RABBIT", "FALCON", "TURTLE"]
    )

    static let fruits = WordPack(
        id: "fruits",
        name: "Fruits",
        symbolName: "apple.logo",
        words: ["APPLE", "MANGO", "PEACH", "GRAPE", "LEMON", "MELON", "PLUM", "BERRY", "PAPAYA", "GUAVA", "ORANGE", "CHERRY"]
    )

    static let kitchen = WordPack(
        id: "kitchen",
        name: "Kitchen",
        symbolName: "fork.knife",
        words: ["OVEN", "FORK", "KNIFE", "PLATE", "SPOON", "BOWL", "WHISK", "PAN", "KETTLE", "GRATER", "LADLE", "TONGS"]
    )

    static let weather = WordPack(
        id: "weather",
        name: "Weather",
        symbolName: "cloud.sun.fill",
        words: ["RAIN", "SNOW", "CLOUD", "SUNNY", "WIND", "STORM", "MIST", "FROST", "HAIL", "THUNDER", "BREEZE", "FOG"]
    )

    static let countries = WordPack(
        id: "countries",
        name: "Countries",
        symbolName: "globe.europe.africa.fill",
        words: ["BRAZIL", "CHINA", "JAPAN", "KENYA", "SPAIN", "EGYPT", "CHILE", "GHANA", "NORWAY", "PERU", "NEPAL", "INDIA"],
        isLocked: true
    )

    static let space = WordPack(
        id: "space",
        name: "Space",
        symbolName: "sparkles",
        words: ["COMET", "STAR", "ORBIT", "LUNAR", "MARS", "VENUS", "PLUTO", "NEBULA", "ROCKET", "GALAXY", "SATURN", "METEOR"],
        isLocked: true
    )

    static let music = WordPack(
        id: "music",
        name: "Music",
        symbolName: "music.note",
        words: ["DRUM", "PIANO", "GUITAR", "VIOLIN", "FLUTE", "CELLO", "BANJO", "HARP", "BASS", "TRUMPET", "OBOE", "TUBA"],
        isLocked: true
    )

    static let sports = WordPack(
        id: "sports",
        name: "Sports",
        symbolName: "sportscourt.fill",
        words: ["SOCCER", "TENNIS", "GOLF", "RUGBY", "HOCKEY", "SKATE", "SURF", "SKI", "BOX", "SWIM", "RUN", "CYCLE"],
        isLocked: true
    )

    static let all: [WordPack] = [animals, fruits, kitchen, weather, countries, space, music, sports]

    static func dailyPack(for date: Date = .now) -> WordPack {
        let components = Calendar.current.dateComponents([.year, .month, .day], from: date)
        let key = (components.year ?? 0) * 10000 + (components.month ?? 0) * 100 + (components.day ?? 0)
        let free = all.filter { !$0.isLocked }
        let base = free[abs(key) % free.count]
        return WordPack(
            id: "daily-\(key)",
            name: "Daily • \(base.name)",
            symbolName: "calendar",
            words: base.words
        )
    }
}
