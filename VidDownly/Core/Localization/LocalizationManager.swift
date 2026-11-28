import Foundation

final class LocalizationManager: ObservableObject {
    static let shared = LocalizationManager()

    @Published private(set) var language: AppLanguage = .english
    private var bundle: Bundle = .main

    private init() {
        reload()
    }

    var locale: Locale {
        Locale(identifier: language.rawValue)
    }

    func reload() {
        let saved = AppLanguage(rawValue: AppPrefs.languageCode) ?? .english
        bundle = Self.bundle(for: saved)
        language = saved
    }

    func apply(_ newLanguage: AppLanguage) {
        AppPrefs.languageCode = newLanguage.rawValue
        bundle = Self.bundle(for: newLanguage)
        language = newLanguage
    }

    func text(_ key: String) -> String {
        bundle.localizedString(forKey: key, value: nil, table: nil)
    }

    private static func bundle(for language: AppLanguage) -> Bundle {
        guard let path = Bundle.main.path(forResource: language.rawValue, ofType: "lproj"),
              let bundle = Bundle(path: path) else { return .main }
        return bundle
    }
}

extension String {
    var localized: String {
        LocalizationManager.shared.text(self)
    }
}
