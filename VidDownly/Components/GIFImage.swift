import SwiftUI
import ImageIO

struct GIFImage: UIViewRepresentable {
    let name: String
    var loops = true
    var onFinish: (() -> Void)?

    func makeUIView(context: Context) -> UIImageView {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        view.clipsToBounds = true
        view.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        view.setContentCompressionResistancePriority(.defaultLow, for: .vertical)

        guard let frames = Self.loadFrames(named: name) else { return view }
        view.animationImages = frames.images
        view.animationDuration = frames.duration
        view.animationRepeatCount = loops ? 0 : 1
        view.image = loops ? frames.images.first : frames.images.last
        view.startAnimating()

        if !loops, let onFinish {
            DispatchQueue.main.asyncAfter(deadline: .now() + frames.duration) { onFinish() }
        }
        return view
    }

    func updateUIView(_ uiView: UIImageView, context: Context) {}

    private static func loadFrames(named name: String) -> (images: [UIImage], duration: Double)? {
        guard let url = Bundle.main.url(forResource: name, withExtension: "gif"),
              let source = CGImageSourceCreateWithURL(url as CFURL, nil) else { return nil }

        var images: [UIImage] = []
        var duration = 0.0
        for index in 0..<CGImageSourceGetCount(source) {
            guard let image = CGImageSourceCreateImageAtIndex(source, index, nil) else { continue }
            images.append(UIImage(cgImage: image))
            duration += frameDuration(source: source, index: index)
        }
        return images.isEmpty ? nil : (images, duration)
    }

    private static func frameDuration(source: CGImageSource, index: Int) -> Double {
        let properties = CGImageSourceCopyPropertiesAtIndex(source, index, nil) as? [CFString: Any]
        let gif = properties?[kCGImagePropertyGIFDictionary] as? [CFString: Any]
        let delay = (gif?[kCGImagePropertyGIFUnclampedDelayTime] as? Double)
            ?? (gif?[kCGImagePropertyGIFDelayTime] as? Double)
            ?? 0.1
        return delay < 0.02 ? 0.1 : delay
    }
}
