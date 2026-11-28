import Foundation

final class LocalizationManager: ObservableObject {
    static let shared = LocalizationManager()

    @Published private(set) var language: AppLanguage = .english
    private let displayLanguage: AppLanguage = .english
    private var bundles: [AppLanguage: Bundle] = [:]

    private init() {
        reload()
    }

    var locale: Locale {
        Locale(identifier: displayLanguage.rawValue)
    }

    func reload() {
        language = AppLanguage(rawValue: AppPrefs.languageCode) ?? .english
    }

    func apply(_ newLanguage: AppLanguage) {
        AppPrefs.languageCode = newLanguage.rawValue
        language = newLanguage
    }

    func text(_ key: String) -> String {
        text(key, in: displayLanguage)
    }

    func text(_ key: String, in language: AppLanguage) -> String {
        let value = bundle(for: language).localizedString(forKey: key, value: nil, table: nil)
        guard value == key, language != .english else { return value }
        return bundle(for: .english).localizedString(forKey: key, value: nil, table: nil)
    }

    private func bundle(for language: AppLanguage) -> Bundle {
        if let cached = bundles[language] { return cached }
        let path = Bundle.main.path(forResource: language.rawValue, ofType: "lproj")
        let bundle = path.flatMap(Bundle.init(path:)) ?? .main
        bundles[language] = bundle
        return bundle
    }
}

extension String {
    var localized: String {
        LocalizationManager.shared.text(self)
    }

    func localized(_ arguments: CVarArg...) -> String {
        String(format: LocalizationManager.shared.text(self), arguments: arguments)
    }
}
