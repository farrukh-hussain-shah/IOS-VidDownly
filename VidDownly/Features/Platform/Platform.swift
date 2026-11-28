import Foundation

struct Platform: Identifiable, Hashable {
    let id: String
    let title: String
    let icon: String
    let homeURL: URL
    let hosts: [String]
    let howToImages: [String]

    func accepts(_ link: String) -> Bool {
        guard let host = URL(string: link.trimmingCharacters(in: .whitespacesAndNewlines))?.host?.lowercased() else {
            return false
        }
        return hosts.contains { host == $0 || host.hasSuffix(".\($0)") }
    }

    private static let facebookSteps = ["ic_download_fb1", "ic_download_fb2", "ic_download_fb3"]

    static let facebook = Platform(id: "facebook", title: "Facebook", icon: "ic_facebook", homeURL: URL(string: "https://m.facebook.com/")!, hosts: ["facebook.com", "fb.watch"], howToImages: facebookSteps)
    static let instagram = Platform(id: "instagram", title: "Instagram", icon: "ic_insta", homeURL: URL(string: "https://www.instagram.com/")!, hosts: ["instagram.com"], howToImages: ["ic_download_insta1", "ic_download_insta2", "ic_download_fb3"])
    static let linkedin = Platform(id: "linkedin", title: "LinkedIn", icon: "ic_linkedin", homeURL: URL(string: "https://www.linkedin.com/")!, hosts: ["linkedin.com"], howToImages: ["ic_download_linkedin1", "ic_download_linkedin2", "ic_download_fb3"])
    static let threads = Platform(id: "threads", title: "Threads", icon: "ic_thread", homeURL: URL(string: "https://www.threads.net/")!, hosts: ["threads.net", "threads.com"], howToImages: facebookSteps)
    static let dailymotion = Platform(id: "dailymotion", title: "Dailymotion", icon: "ic_daily_motion", homeURL: URL(string: "https://www.dailymotion.com/")!, hosts: ["dailymotion.com", "dai.ly"], howToImages: facebookSteps)
    static let imdb = Platform(id: "imdb", title: "IMDb", icon: "ic_imdb", homeURL: URL(string: "https://m.imdb.com/")!, hosts: ["imdb.com"], howToImages: facebookSteps)
    static let likee = Platform(id: "likee", title: "Likee", icon: "ic_likee", homeURL: URL(string: "https://likee.video/")!, hosts: ["likee.video"], howToImages: facebookSteps)
    static let twitter = Platform(id: "twitter", title: "Twitter", icon: "ic_twitter", homeURL: URL(string: "https://x.com/")!, hosts: ["twitter.com", "x.com"], howToImages: ["ic_download_twitter1", "ic_download_twitter2", "ic_download_fb3"])
    static let pinterest = Platform(id: "pinterest", title: "Pinterest", icon: "ic_pinterest", homeURL: URL(string: "https://www.pinterest.com/")!, hosts: ["pinterest.com", "pin.it"], howToImages: facebookSteps)
    static let veoh = Platform(id: "veoh", title: "Veoh", icon: "ic_veoh", homeURL: URL(string: "https://www.veoh.com/")!, hosts: ["veoh.com"], howToImages: facebookSteps)
}
