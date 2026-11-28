import Foundation

struct Website: Identifiable {
    let id: String
    let name: String
    let icon: String

    static let all: [Website] = [
        Website(id: "saver", name: "Saver", icon: "ic_saver"),
        Website(id: "facebook", name: "Febook", icon: "ic_facebook"),
        Website(id: "shorts", name: "Shorts", icon: "ic_shorts"),
        Website(id: "instagram", name: "Intagm", icon: "ic_insta"),
        Website(id: "videoHub", name: "Video Hub", icon: "ic_video_hub"),
        Website(id: "linkedin", name: "LinkedIn", icon: "ic_linkedin"),
        Website(id: "watch", name: "Watch", icon: "ic_watch"),
        Website(id: "threads", name: "Theads", icon: "ic_thread"),
        Website(id: "dailymotion", name: "Dailymotion", icon: "ic_daily_motion"),
        Website(id: "imdb", name: "IMDb", icon: "ic_imdb"),
        Website(id: "trending", name: "Trending", icon: "ic_trending"),
        Website(id: "likee", name: "Likee", icon: "ic_likee"),
        Website(id: "twitter", name: "Titter", icon: "ic_twitter"),
        Website(id: "pinterest", name: "Pinterist", icon: "ic_pinterest"),
        Website(id: "veoh", name: "Veoh", icon: "ic_veoh")
    ]
}
