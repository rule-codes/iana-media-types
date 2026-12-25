public import IETF_RFC_6838

extension IETF.RFC.`6838`.MediaType.Name {

    static func registered(_ rawValue: String) -> Self {
        Self(__unchecked: (), rawValue: rawValue)
    }
}

extension IETF.RFC.`6838`.MediaType {

    static func registered(_ type: String, _ subtype: String) -> Self {
        Self(type: .registered(type), subtype: .registered(subtype))
    }
}

extension IETF.RFC.`6838`.MediaType {

    public static let plain = registered("text", "plain")

    public static let html = registered("text", "html")

    public static let css = registered("text", "css")

    public static let csv = registered("text", "csv")

    public static let xml = registered("text", "xml")

    public static let json = registered("application", "json")

    public static let webManifest = registered("application", "manifest+json")

    public static let xmlApp = registered("application", "xml")

    public static let pdf = registered("application", "pdf")

    public static let zip = registered("application", "zip")

    public static let gzip = registered("application", "gzip")

    public static let tar = registered("application", "x-tar")

    public static let octetStream = registered("application", "octet-stream")

    public static let formUrlEncoded = registered("application", "x-www-form-urlencoded")

    public static let formData = registered("multipart", "form-data")

    public static let jpeg = registered("image", "jpeg")

    public static let png = registered("image", "png")

    public static let gif = registered("image", "gif")

    public static let svg = registered("image", "svg+xml")

    public static let webp = registered("image", "webp")

    public static let avif = registered("image", "avif")

    public static let ico = registered("image", "x-icon")

    public static let mp3 = registered("audio", "mpeg")

    public static let wav = registered("audio", "wav")

    public static let oggAudio = registered("audio", "ogg")

    public static let mp4 = registered("video", "mp4")

    public static let webm = registered("video", "webm")

    public static let oggVideo = registered("video", "ogg")

    public static let woff = registered("font", "woff")

    public static let woff2 = registered("font", "woff2")

    public static let ttf = registered("font", "ttf")

    public static let otf = registered("font", "otf")

    public static let javascript = registered("text", "javascript")

    public static let rss = registered("application", "rss+xml")

    public static let atom = registered("application", "atom+xml")

    public static let feedJSON = registered("application", "feed+json")

    public static let multipartMixed = registered("multipart", "mixed")

    public static let multipartAlternative = registered("multipart", "alternative")

    public static let webmAudio = registered("audio", "webm")
}
