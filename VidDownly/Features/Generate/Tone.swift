import Foundation

enum GenerateKind: Hashable {
    case tags
    case posts
}

struct Tone: Identifiable, Hashable {
    let id: String
    let name: String
    let icon: String

    static let all: [Tone] = [
        Tone(id: "funny", name: "Funny", icon: "ic_funny"),
        Tone(id: "humorous", name: "Humorous", icon: "ic_humorous"),
        Tone(id: "series", name: "Series", icon: "ic_series"),
        Tone(id: "friendly", name: "Friendly", icon: "ic_friendly"),
        Tone(id: "motivational", name: "Motivational", icon: "ic_motivational"),
        Tone(id: "enthusiastic", name: "Enthusiastic", icon: "ic_enthusiastic"),
        Tone(id: "professional", name: "Professional", icon: "ic_professional"),
        Tone(id: "gentle", name: "Gentle", icon: "ic_gentle"),
        Tone(id: "else", name: "Else...", icon: "ic_else")
    ]
}
