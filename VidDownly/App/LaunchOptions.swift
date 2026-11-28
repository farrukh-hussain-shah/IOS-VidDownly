import Foundation

enum LaunchOptions {
    static func apply() {
        let arguments = ProcessInfo.processInfo.arguments
        if arguments.contains("-resetState") {
            AppPrefs.reset()
            LocalizationManager.shared.reload()
        }
        if let index = arguments.firstIndex(of: "-language"), index + 1 < arguments.count,
           let language = AppLanguage(rawValue: arguments[index + 1]) {
            LocalizationManager.shared.apply(language)
        }
    }
}
