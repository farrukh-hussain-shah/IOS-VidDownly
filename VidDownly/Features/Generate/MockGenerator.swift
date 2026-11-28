import Foundation

struct GeneratedContent: Equatable {
    let intro: String
    let items: [String]

    var plainText: String {
        ([intro] + items).joined(separator: "\n")
    }
}

enum MockGenerator {
    static func generate(_ kind: GenerateKind, caption: String, tone: Tone) -> GeneratedContent {
        let topic = caption.trimmingCharacters(in: .whitespacesAndNewlines)
        let mood = tone.id == "else" ? "creative".localized : tone.name.lowercased()
        switch kind {
        case .tags:
            return GeneratedContent(
                intro: "tags_intro".localized(mood, topic),
                items: tags(for: topic, tone: tone)
            )
        case .posts:
            return GeneratedContent(
                intro: "posts_intro".localized(mood, topic),
                items: Array(postPool(for: tone).shuffled().prefix(4))
            )
        }
    }

    private static func tags(for topic: String, tone: Tone) -> [String] {
        let words = topic
            .components(separatedBy: CharacterSet.alphanumerics.inverted)
            .filter { !$0.isEmpty }
            .map { $0.prefix(1).uppercased() + $0.dropFirst().lowercased() }
        let topicTag = words.isEmpty ? [] : ["#" + words.joined()]
        let wordTags = words.filter { $0.count > 3 }.prefix(2).map { "#\($0)" }
        let pool = tagPool(for: tone).shuffled().prefix(9 - topicTag.count - wordTags.count)
        return topicTag + wordTags + pool
    }

    private static func tagPool(for tone: Tone) -> [String] {
        let common = ["#MemoriesMade", "#ExploreMore", "#GoodVibesOnly", "#NextStop", "#DreamBig", "#InstaDaily", "#TrendingNow", "#StoryTime"]
        switch tone.id {
        case "funny", "humorous":
            return common + ["#LOL", "#JustForLaughs", "#NoFilterNeeded", "#OopsMoment", "#FunTimes"]
        case "motivational", "enthusiastic":
            return common + ["#NeverGiveUp", "#KeepGoing", "#AdventureFilled", "#LevelUp", "#MakeItHappen"]
        case "professional":
            return common + ["#Growth", "#Leadership", "#WorkLife", "#Milestone", "#Teamwork"]
        case "gentle", "friendly":
            return common + ["#WarmMoments", "#Grateful", "#SlowLiving", "#WithLove", "#HappyHeart"]
        default:
            return common + ["#BingeWorthy", "#ToBeContinued", "#Episode", "#WanderLust", "#TourComplete"]
        }
    }

    private static func postPool(for tone: Tone) -> [String] {
        switch tone.id {
        case "funny", "humorous":
            return ["Plot twist: I actually had fun.", "Came for the views, stayed for the snacks.", "My camera roll is now 90% this.", "Warning: may cause extreme jealousy.", "Not lost, just exploring with style."]
        case "motivational", "enthusiastic":
            return ["Every step counts, keep moving forward.", "Big dreams start with small moments.", "Chasing goals and sunsets.", "Today's effort, tomorrow's story.", "Energy high, limits low."]
        case "professional":
            return ["Grateful for the progress and the people.", "Another milestone reached, on to the next.", "Learning, building and growing every day.", "Proud of what we achieved together.", "Focused on quality, driven by purpose."]
        default:
            return ["Making memories one adventure at a time.", "Soaking up the sun & good vibes.", "Exploring new places and faces.", "Life is short, make every trip count.", "Simple moments, full heart."]
        }
    }
}
