import Foundation

enum GenerateKind: Hashable {
    case tags
    case posts
}

struct Tone: Identifiable, Hashable {
    let id: String
    let icon: String

    var name: String {
        "tone_\(id)".localized
    }

    static let all: [Tone] = [
        Tone(id: "funny", icon: "ic_funny"),
        Tone(id: "humorous", icon: "ic_humorous"),
        Tone(id: "series", icon: "ic_series"),
        Tone(id: "friendly", icon: "ic_friendly"),
        Tone(id: "motivational", icon: "ic_motivational"),
        Tone(id: "enthusiastic", icon: "ic_enthusiastic"),
        Tone(id: "professional", icon: "ic_professional"),
        Tone(id: "gentle", icon: "ic_gentle"),
        Tone(id: "else", icon: "ic_else")
    ]
}
