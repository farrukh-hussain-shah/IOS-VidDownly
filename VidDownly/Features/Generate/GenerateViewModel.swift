import Foundation

final class GenerateViewModel: ObservableObject {
    enum State: Equatable {
        case input
        case generating
        case result(GeneratedContent)
    }

    let kind: GenerateKind
    let platform: Platform

    @Published var caption = ""
    @Published var tone: Tone? = Tone.all.first
    @Published private(set) var state: State = .input

    init(kind: GenerateKind, platform: Platform) {
        self.kind = kind
        self.platform = platform
    }

    var canGenerate: Bool {
        !caption.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && tone != nil
    }

    var resultText: String? {
        if case .result(let content) = state { return content.plainText }
        return nil
    }

    func generate() {
        guard canGenerate, let tone else { return }
        state = .generating
        let snapshot = caption
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
            guard let self else { return }
            self.state = .result(MockGenerator.generate(self.kind, caption: snapshot, tone: tone))
        }
    }
}
