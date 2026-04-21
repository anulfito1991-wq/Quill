import Foundation

enum WordPacks {

    // MARK: - Free packs

    static let animals = WordPack(
        id: "animals",
        name: "Animals",
        symbolName: "pawprint.fill",
        words: [
            "TIGER", "PANDA", "EAGLE", "SHARK", "KOALA", "OTTER", "HORSE", "ZEBRA",
            "MOOSE", "RABBIT", "FALCON", "TURTLE", "LION", "BEAR", "WOLF", "FOX",
            "DEER", "CAMEL", "SHEEP", "GOAT", "COW", "PIG", "DONKEY", "LLAMA",
            "SKUNK", "BADGER", "WEASEL", "FERRET", "MOUSE", "RAT", "SQUIRREL",
            "BEAVER", "HIPPO", "RHINO", "GIRAFFE", "ELK", "BISON", "SEAL",
            "WALRUS", "DOLPHIN", "WHALE", "OCTOPUS", "CRAB", "LOBSTER", "SHRIMP",
            "SALMON", "TROUT", "TUNA", "SNAKE", "LIZARD"
        ]
    )

    static let fruits = WordPack(
        id: "fruits",
        name: "Fruits",
        symbolName: "apple.logo",
        words: [
            "APPLE", "MANGO", "PEACH", "GRAPE", "LEMON", "MELON", "PLUM", "BERRY",
            "PAPAYA", "GUAVA", "ORANGE", "CHERRY", "BANANA", "PEAR", "FIG",
            "DATE", "LIME", "KIWI", "APRICOT", "RAISIN", "PRUNE", "PERSIMMON",
            "LYCHEE", "POMELO", "QUINCE", "CURRANT", "PASSION", "TANGERINE",
            "CLEMENTINE", "STARFRUIT", "DRAGONFRUIT", "CRANBERRY", "BLUEBERRY",
            "STRAWBERRY", "BLACKBERRY", "RASPBERRY", "GOOSEBERRY", "ELDERBERRY",
            "COCONUT", "AVOCADO", "OLIVE", "POMEGRANATE", "NECTARINE", "JACKFRUIT"
        ]
    )

    static let kitchen = WordPack(
        id: "kitchen",
        name: "Kitchen",
        symbolName: "fork.knife",
        words: [
            "OVEN", "FORK", "KNIFE", "PLATE", "SPOON", "BOWL", "WHISK", "PAN",
            "KETTLE", "GRATER", "LADLE", "TONGS", "SKILLET", "POT", "BLENDER",
            "TOASTER", "MIXER", "SIEVE", "ROLLING", "CUTTER", "BOARD", "PEELER",
            "OPENER", "APRON", "RECIPE", "BURNER", "STOVE", "FRIDGE", "FREEZER",
            "MICROWAVE", "PITCHER", "GLASS", "MUG", "NAPKIN", "DRAIN", "SINK",
            "FAUCET", "COUNTER", "PANTRY", "SHELF", "DRAWER", "CABINET", "SPICE",
            "SALT", "PEPPER", "SUGAR", "FLOUR", "BUTTER"
        ]
    )

    static let weather = WordPack(
        id: "weather",
        name: "Weather",
        symbolName: "cloud.sun.fill",
        words: [
            "RAIN", "SNOW", "CLOUD", "SUNNY", "WIND", "STORM", "MIST", "FROST",
            "HAIL", "THUNDER", "BREEZE", "FOG", "DRIZZLE", "SHOWER", "LIGHTNING",
            "RAINBOW", "SLEET", "BLIZZARD", "HURRICANE", "TORNADO", "CYCLONE",
            "TYPHOON", "MONSOON", "HUMID", "DRY", "WARM", "COLD", "HOT", "COOL",
            "CHILL", "GUST", "DOWNPOUR", "OVERCAST", "CLEAR", "DEW", "ICE",
            "FLOOD", "DROUGHT", "HEAT", "WAVE", "FORECAST", "CLIMATE", "SEASON",
            "SUMMER", "WINTER", "SPRING", "AUTUMN", "FALL"
        ]
    )

    static let colors = WordPack(
        id: "colors",
        name: "Colors",
        symbolName: "paintpalette.fill",
        words: [
            "RED", "BLUE", "GREEN", "YELLOW", "ORANGE", "PURPLE", "PINK", "BROWN",
            "BLACK", "WHITE", "GRAY", "GOLD", "SILVER", "BRONZE", "CRIMSON",
            "SCARLET", "MAROON", "RUBY", "ROSE", "CORAL", "SALMON", "PEACH",
            "AMBER", "BEIGE", "IVORY", "CREAM", "TAN", "KHAKI", "OLIVE", "LIME",
            "TEAL", "CYAN", "AZURE", "NAVY", "INDIGO", "VIOLET", "LAVENDER",
            "MAGENTA", "TURQUOISE", "MINT", "JADE", "EMERALD", "SAPPHIRE",
            "CHARCOAL", "SLATE"
        ]
    )

    static let flowers = WordPack(
        id: "flowers",
        name: "Flowers",
        symbolName: "camera.macro",
        words: [
            "ROSE", "TULIP", "LILY", "DAISY", "IRIS", "PEONY", "ORCHID", "POPPY",
            "PANSY", "CARNATION", "AZALEA", "BEGONIA", "DAHLIA", "FUCHSIA",
            "GARDENIA", "HYDRANGEA", "JASMINE", "LILAC", "MAGNOLIA", "MARIGOLD",
            "NARCISSUS", "OLEANDER", "PETUNIA", "PRIMROSE", "QUEEN", "SUNFLOWER",
            "VIOLET", "WISTERIA", "ZINNIA", "BLUEBELL", "BUTTERCUP", "CROCUS",
            "DANDELION", "FOXGLOVE", "GERANIUM", "HIBISCUS", "HONEYSUCKLE",
            "LARKSPUR", "CLOVER", "BLOSSOM"
        ]
    )

    static let body = WordPack(
        id: "body",
        name: "Human Body",
        symbolName: "figure.stand",
        words: [
            "HEAD", "NECK", "SHOULDER", "ARM", "ELBOW", "WRIST", "HAND", "FINGER",
            "THUMB", "CHEST", "HEART", "LUNG", "LIVER", "KIDNEY", "STOMACH",
            "SPINE", "HIP", "LEG", "KNEE", "ANKLE", "FOOT", "TOE", "HEEL", "SKIN",
            "BRAIN", "NERVE", "MUSCLE", "BONE", "BLOOD", "VEIN", "ARTERY", "EAR",
            "EYE", "NOSE", "MOUTH", "LIP", "TONGUE", "TOOTH", "CHEEK", "CHIN",
            "FACE", "JAW", "PALM", "WAIST", "RIB"
        ]
    )

    static let time = WordPack(
        id: "time",
        name: "Time",
        symbolName: "clock.fill",
        words: [
            "MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY",
            "SUNDAY", "JANUARY", "FEBRUARY", "MARCH", "APRIL", "MAY", "JUNE",
            "JULY", "AUGUST", "SEPTEMBER", "OCTOBER", "NOVEMBER", "DECEMBER",
            "HOUR", "MINUTE", "SECOND", "DAY", "WEEK", "MONTH", "YEAR", "DECADE",
            "CENTURY", "DAWN", "NOON", "DUSK", "NIGHT", "MORNING", "EVENING",
            "MIDNIGHT", "TODAY", "YESTERDAY", "TOMORROW", "ALARM", "CLOCK",
            "CALENDAR", "SCHEDULE", "FUTURE", "PAST"
        ]
    )

    static let music = WordPack(
        id: "music",
        name: "Music",
        symbolName: "music.note",
        words: [
            "DRUM", "PIANO", "GUITAR", "VIOLIN", "FLUTE", "CELLO", "BANJO", "HARP",
            "BASS", "TRUMPET", "OBOE", "TUBA", "CLARINET", "SAXOPHONE", "ORGAN",
            "ACCORDION", "HARMONICA", "MANDOLIN", "MARIMBA", "XYLOPHONE",
            "TAMBOURINE", "UKULELE", "SONATA", "SYMPHONY", "OPERA", "CHORUS",
            "MELODY", "HARMONY", "RHYTHM", "TEMPO", "NOTE", "CHORD", "SCALE",
            "STAVE", "TREBLE", "BASS", "SHARP", "FLAT", "MAJOR", "MINOR",
            "ALLEGRO", "LARGO", "CONCERT", "RECITAL", "BAND", "QUARTET",
            "DUET", "SOLO"
        ]
    )

    static let sports = WordPack(
        id: "sports",
        name: "Sports",
        symbolName: "sportscourt.fill",
        words: [
            "SOCCER", "TENNIS", "GOLF", "RUGBY", "HOCKEY", "SKATE", "SURF", "SKI",
            "BOX", "SWIM", "RUN", "CYCLE", "BASEBALL", "BASKETBALL", "FOOTBALL",
            "VOLLEYBALL", "HANDBALL", "LACROSSE", "CRICKET", "BADMINTON", "SQUASH",
            "POLO", "FENCING", "ARCHERY", "JUDO", "KARATE", "WRESTLING", "SAILING",
            "ROWING", "CLIMBING", "DIVING", "GYMNASTICS", "BOWLING", "BILLIARDS",
            "CURLING", "DARTS", "MARATHON", "SPRINT", "HURDLE", "DISCUS", "JAVELIN",
            "SHOTPUT", "RELAY", "COACH", "TEAM", "REFEREE"
        ]
    )

    // MARK: - Plus packs

    static let countries = WordPack(
        id: "countries",
        name: "Countries",
        symbolName: "globe.europe.africa.fill",
        words: [
            "BRAZIL", "CHINA", "JAPAN", "KENYA", "SPAIN", "EGYPT", "CHILE", "GHANA",
            "NORWAY", "PERU", "NEPAL", "INDIA", "CANADA", "MEXICO", "FRANCE",
            "ITALY", "GERMANY", "POLAND", "SWEDEN", "GREECE", "TURKEY", "IRELAND",
            "ICELAND", "FINLAND", "DENMARK", "PORTUGAL", "ROMANIA", "HUNGARY",
            "AUSTRIA", "BELGIUM", "SWITZERLAND", "NIGERIA", "MOROCCO", "TUNISIA",
            "THAILAND", "VIETNAM", "SINGAPORE", "MALAYSIA", "PHILIPPINES",
            "INDONESIA", "KOREA", "ARGENTINA", "COLOMBIA", "URUGUAY", "PARAGUAY",
            "ECUADOR", "BOLIVIA", "PANAMA", "CUBA"
        ],
        isLocked: true
    )

    static let space = WordPack(
        id: "space",
        name: "Space",
        symbolName: "sparkles",
        words: [
            "COMET", "STAR", "ORBIT", "LUNAR", "MARS", "VENUS", "PLUTO", "NEBULA",
            "ROCKET", "GALAXY", "SATURN", "METEOR", "MERCURY", "JUPITER", "URANUS",
            "NEPTUNE", "EARTH", "MOON", "SUN", "ECLIPSE", "ASTEROID", "CRATER",
            "PLANET", "COSMOS", "UNIVERSE", "CONSTELLATION", "QUASAR", "PULSAR",
            "SUPERNOVA", "BLACKHOLE", "ASTRONAUT", "COSMONAUT", "LAUNCH",
            "SHUTTLE", "STATION", "SATELLITE", "TELESCOPE", "OBSERVATORY",
            "GRAVITY", "ORBIT", "ECLIPTIC", "LIGHTYEAR", "SOLAR", "STELLAR",
            "MILKYWAY"
        ],
        isLocked: true
    )

    static let mythology = WordPack(
        id: "mythology",
        name: "Mythology",
        symbolName: "flame.fill",
        words: [
            "ZEUS", "HERA", "ATHENA", "APOLLO", "ARES", "HADES", "POSEIDON",
            "ARTEMIS", "HERMES", "APHRODITE", "HEPHAESTUS", "DEMETER", "DIONYSUS",
            "CRONOS", "GAIA", "TITAN", "OLYMPUS", "OLYMPIAN", "HERCULES", "ACHILLES",
            "ODYSSEUS", "PERSEUS", "THESEUS", "JASON", "ARGONAUT", "HYDRA",
            "MINOTAUR", "MEDUSA", "CENTAUR", "GORGON", "CYCLOPS", "HARPY", "PHOENIX",
            "DRAGON", "GRIFFIN", "PEGASUS", "UNICORN", "VALKYRIE", "ODIN", "THOR",
            "LOKI", "FREYA", "BALDUR", "NORSE", "VIKING"
        ],
        isLocked: true
    )

    static let shakespeare = WordPack(
        id: "shakespeare",
        name: "Shakespeare",
        symbolName: "theatermasks.fill",
        words: [
            "HAMLET", "MACBETH", "OTHELLO", "LEAR", "JULIET", "ROMEO", "PORTIA",
            "BRUTUS", "CAESAR", "IAGO", "PROSPERO", "OBERON", "TITANIA", "PUCK",
            "FALSTAFF", "SHYLOCK", "BEATRICE", "BENEDICK", "VIOLA", "MALVOLIO",
            "CORDELIA", "OPHELIA", "TEMPEST", "VENICE", "VERONA", "DENMARK",
            "SCOTLAND", "ENGLAND", "STRATFORD", "GLOBE", "SONNET", "VERSE",
            "IAMBIC", "TRAGEDY", "COMEDY", "HISTORY", "DRAMA", "STAGE", "ACTOR",
            "PLAYER", "THEATER", "MONOLOGUE", "SOLILOQUY", "EPILOGUE", "PROLOGUE"
        ],
        isLocked: true
    )

    static let cocktails = WordPack(
        id: "cocktails",
        name: "Cocktails",
        symbolName: "wineglass.fill",
        words: [
            "MARTINI", "MOJITO", "MANHATTAN", "NEGRONI", "DAIQUIRI", "MARGARITA",
            "MIMOSA", "BELLINI", "SPRITZ", "GIMLET", "SIDECAR", "SAZERAC",
            "OLDFASHIONED", "COSMOPOLITAN", "PALOMA", "APEROL", "CAMPARI",
            "VERMOUTH", "WHISKEY", "BOURBON", "TEQUILA", "VODKA", "GIN", "RUM",
            "BRANDY", "COGNAC", "MEZCAL", "SANGRIA", "PUNCH", "TONIC", "SELTZER",
            "BITTERS", "SYRUP", "TWIST", "GARNISH", "SHAKER", "STIRRER", "JIGGER",
            "MUDDLER", "COUPE", "HIGHBALL"
        ],
        isLocked: true
    )

    static let dogs = WordPack(
        id: "dogs",
        name: "Dog Breeds",
        symbolName: "pawprint.circle.fill",
        words: [
            "LABRADOR", "POODLE", "BEAGLE", "BULLDOG", "CORGI", "HUSKY", "DALMATIAN",
            "ROTTWEILER", "DOBERMAN", "DACHSHUND", "POMERANIAN", "CHIHUAHUA",
            "MASTIFF", "BOXER", "AKITA", "BASSET", "COLLIE", "SHEPHERD", "TERRIER",
            "SPANIEL", "RETRIEVER", "GREYHOUND", "WHIPPET", "PUG", "SAMOYED",
            "MALAMUTE", "SCHNAUZER", "BICHON", "HAVANESE", "MALTESE", "SHIHTZU",
            "PAPILLON", "PEKINGESE", "BORZOI", "SALUKI", "VIZSLA", "WEIMARANER",
            "PITBULL", "BULLTERRIER", "CHOWCHOW"
        ],
        isLocked: true
    )

    static let cats = WordPack(
        id: "cats",
        name: "Cat Breeds",
        symbolName: "cat.fill",
        words: [
            "PERSIAN", "SIAMESE", "BENGAL", "RAGDOLL", "SPHYNX", "MAINE", "MANX",
            "BURMESE", "BIRMAN", "HIMALAYAN", "BRITISH", "SCOTTISH", "RUSSIAN",
            "BALINESE", "ABYSSINIAN", "OCICAT", "SAVANNAH", "BOMBAY", "TURKISH",
            "NORWEGIAN", "SIBERIAN", "CHARTREUX", "SOMALI", "CORNISH", "DEVON",
            "JAVANESE", "NEBELUNG", "ORIENTAL", "PIXIEBOB", "RAGAMUFFIN", "SELKIRK",
            "SINGAPURA", "SNOWSHOE", "TONKINESE", "TURKISH", "VAN"
        ],
        isLocked: true
    )

    static let birds = WordPack(
        id: "birds",
        name: "Birds",
        symbolName: "bird.fill",
        words: [
            "EAGLE", "HAWK", "FALCON", "OWL", "SPARROW", "ROBIN", "BLUEJAY", "CARDINAL",
            "CROW", "RAVEN", "MAGPIE", "STARLING", "FINCH", "CANARY", "PARAKEET",
            "PARROT", "COCKATOO", "MACAW", "TOUCAN", "PELICAN", "HERON", "STORK",
            "CRANE", "FLAMINGO", "SWAN", "GOOSE", "DUCK", "MALLARD", "TEAL",
            "PIGEON", "DOVE", "SEAGULL", "ALBATROSS", "PUFFIN", "PENGUIN", "OSTRICH",
            "EMU", "KIWI", "PEACOCK", "PHEASANT", "QUAIL", "TURKEY", "WOODPECKER",
            "HUMMINGBIRD", "NIGHTINGALE"
        ],
        isLocked: true
    )

    static let vehicles = WordPack(
        id: "vehicles",
        name: "Vehicles",
        symbolName: "car.fill",
        words: [
            "CAR", "TRUCK", "BUS", "VAN", "SEDAN", "COUPE", "WAGON", "MINIVAN",
            "SUV", "PICKUP", "CONVERTIBLE", "HATCHBACK", "MOTORCYCLE", "SCOOTER",
            "BICYCLE", "TRICYCLE", "UNICYCLE", "TRAIN", "SUBWAY", "TROLLEY", "TRAM",
            "MONORAIL", "FERRY", "BOAT", "SHIP", "YACHT", "SAILBOAT", "CANOE",
            "KAYAK", "RAFT", "SUBMARINE", "AIRPLANE", "JET", "HELICOPTER", "GLIDER",
            "BALLOON", "ZEPPELIN", "ROCKET", "SHUTTLE", "TRACTOR", "BULLDOZER",
            "AMBULANCE", "TAXI", "SEGWAY"
        ],
        isLocked: true
    )

    static let dance = WordPack(
        id: "dance",
        name: "Dance",
        symbolName: "figure.dance",
        words: [
            "BALLET", "TANGO", "SALSA", "WALTZ", "FOXTROT", "RUMBA", "SAMBA",
            "MAMBO", "CHACHA", "BACHATA", "MERENGUE", "PASODOBLE", "JIVE",
            "SWING", "LINDY", "CHARLESTON", "FLAMENCO", "BELLYDANCE", "HIPHOP",
            "BREAKDANCE", "TAP", "JAZZ", "CONTEMPORARY", "MODERN", "FOLK", "FOLK",
            "CLOG", "SQUARE", "BARN", "POLKA", "MAZURKA", "MINUET", "GAVOTTE",
            "SARABANDE", "BOLERO", "MACARENA", "TWIST"
        ],
        isLocked: true
    )

    static let occupations = WordPack(
        id: "occupations",
        name: "Occupations",
        symbolName: "briefcase.fill",
        words: [
            "DOCTOR", "NURSE", "TEACHER", "LAWYER", "ENGINEER", "PROGRAMMER",
            "DESIGNER", "ARCHITECT", "ARTIST", "MUSICIAN", "WRITER", "AUTHOR",
            "EDITOR", "JOURNALIST", "PHOTOGRAPHER", "CHEF", "BAKER", "BUTCHER",
            "FARMER", "GARDENER", "BUILDER", "CARPENTER", "PLUMBER", "ELECTRICIAN",
            "MECHANIC", "DRIVER", "PILOT", "SAILOR", "SOLDIER", "POLICE", "JUDGE",
            "BANKER", "ACCOUNTANT", "ACTOR", "DIRECTOR", "PRODUCER", "SCIENTIST",
            "BIOLOGIST", "CHEMIST", "PHYSICIST", "DENTIST", "VETERINARIAN",
            "LIBRARIAN"
        ],
        isLocked: true
    )

    static let architecture = WordPack(
        id: "architecture",
        name: "Architecture",
        symbolName: "building.columns.fill",
        words: [
            "ARCH", "COLUMN", "DOME", "SPIRE", "TOWER", "CASTLE", "PALACE", "MANOR",
            "MANSION", "COTTAGE", "CHATEAU", "CATHEDRAL", "CHAPEL", "TEMPLE",
            "PAGODA", "MOSQUE", "MINARET", "PYRAMID", "OBELISK", "MONUMENT",
            "BRIDGE", "AQUEDUCT", "VIADUCT", "TUNNEL", "COLONNADE", "PORTICO",
            "VERANDA", "BALCONY", "TERRACE", "COURTYARD", "ATRIUM", "CUPOLA",
            "TURRET", "BUTTRESS", "GARGOYLE", "FACADE", "GOTHIC", "BAROQUE",
            "ROCOCO", "MODERN", "MINIMAL", "BRUTALIST"
        ],
        isLocked: true
    )

    static let gemstones = WordPack(
        id: "gemstones",
        name: "Gemstones",
        symbolName: "diamond.fill",
        words: [
            "DIAMOND", "RUBY", "EMERALD", "SAPPHIRE", "PEARL", "OPAL", "TOPAZ",
            "AMETHYST", "AQUAMARINE", "GARNET", "CITRINE", "PERIDOT", "TURQUOISE",
            "JADE", "ONYX", "AGATE", "QUARTZ", "CRYSTAL", "BERYL", "SPINEL",
            "TANZANITE", "TOURMALINE", "ZIRCON", "LAPIS", "LAZULI", "CORAL",
            "AMBER", "MOONSTONE", "SUNSTONE", "CARNELIAN", "JASPER", "OBSIDIAN",
            "FLUORITE", "HEMATITE", "MALACHITE", "CHRYSOPRASE"
        ],
        isLocked: true
    )

    static let trees = WordPack(
        id: "trees",
        name: "Trees",
        symbolName: "tree.fill",
        words: [
            "OAK", "PINE", "MAPLE", "BIRCH", "ELM", "ASH", "CEDAR", "WILLOW",
            "REDWOOD", "SEQUOIA", "SPRUCE", "FIR", "CYPRESS", "JUNIPER", "POPLAR",
            "ASPEN", "ALDER", "BEECH", "HICKORY", "WALNUT", "CHESTNUT", "PECAN",
            "ALMOND", "MAGNOLIA", "DOGWOOD", "LOCUST", "SYCAMORE", "MULBERRY",
            "LINDEN", "HOLLY", "YEW", "MAHOGANY", "TEAK", "EBONY", "BAOBAB",
            "EUCALYPTUS", "ACACIA"
        ],
        isLocked: true
    )

    static let holidays = WordPack(
        id: "holidays",
        name: "Holidays",
        symbolName: "gift.fill",
        words: [
            "CHRISTMAS", "EASTER", "HALLOWEEN", "THANKSGIVING", "HANUKKAH", "DIWALI",
            "RAMADAN", "PASSOVER", "KWANZAA", "NEWYEAR", "VALENTINES", "INDEPENDENCE",
            "LABOR", "MEMORIAL", "VETERANS", "COLUMBUS", "PRESIDENTS", "MARTIN",
            "LUTHER", "FATHERS", "MOTHERS", "EARTH", "ARBOR", "HARVEST", "SOLSTICE",
            "EQUINOX", "HOLIDAY", "CELEBRATION", "FESTIVAL", "PARADE", "FIREWORKS",
            "CAROL", "MISTLETOE", "OGLING", "CANDLE", "FEAST"
        ],
        isLocked: true
    )

    // MARK: - Catalog

    static let all: [WordPack] = [
        animals, fruits, kitchen, weather, colors, flowers, body, time, music, sports,
        countries, space, mythology, shakespeare, cocktails, dogs, cats, birds, vehicles,
        dance, occupations, architecture, gemstones, trees, holidays
    ]

    /// Deterministic daily pack selection by date. Everyone sees the same pack on the same day.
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

    static func dailyKey(for date: Date = .now) -> Int {
        let c = Calendar.current.dateComponents([.year, .month, .day], from: date)
        return (c.year ?? 0) * 10000 + (c.month ?? 0) * 100 + (c.day ?? 0)
    }
}
