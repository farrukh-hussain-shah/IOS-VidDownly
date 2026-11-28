import Foundation

enum AppLanguage: String, CaseIterable, Identifiable {
    case english = "en"
    case arabic = "ar"
    case hindi = "hi"
    case portuguese = "pt-PT"
    case russian = "ru"
    case chinese = "zh-Hans"
    case spanish = "es"
    case german = "de"
    case urdu = "ur"

    var id: String { rawValue }

    var localeIdentifier: String {
        self == .english ? "en_US" : rawValue
    }

    var title: String {
        switch self {
        case .english: return "English"
        case .arabic: return "Arabic (العربية)"
        case .hindi: return "Hindi (हिंदी)"
        case .portuguese: return "Portuguese (Português)"
        case .russian: return "Russian (Русский)"
        case .chinese: return "Chinese"
        case .spanish: return "Spanish"
        case .german: return "German"
        case .urdu: return "Urdu (اردو)"
        }
    }

    var subtitle: String {
        switch self {
        case .english: return "Select English"
        case .arabic: return "اختر اللغة العربية"
        case .hindi: return "हिंदी का चयन करें"
        case .portuguese: return "Selecione Português"
        case .russian: return "Выберите русский"
        case .chinese: return "選擇中文"
        case .spanish: return "Seleccionar español"
        case .german: return "Wählen Sie Deutsch"
        case .urdu: return "اردو منتخب کریں"
        }
    }

    var flag: String {
        switch self {
        case .english: return "english_flag"
        case .arabic: return "flag_saudi"
        case .hindi: return "flag_india"
        case .portuguese: return "flag_portugal"
        case .russian: return "ic_russian_flg"
        case .chinese: return "flag_china"
        case .spanish: return "ic_spain"
        case .german: return "ic_germany"
        case .urdu: return "ic_flg_pak"
        }
    }
}
