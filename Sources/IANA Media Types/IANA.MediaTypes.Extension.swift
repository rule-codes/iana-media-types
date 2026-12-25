public import IETF_RFC_6838

extension IANA.MediaTypes {
    @frozen public struct Extension: Hashable {
        public let rawValue: String

        public let mediaType: IETF.RFC.`6838`.MediaType

        public init?(_ name: String) {
            let key = name.lowercased()
            guard let registered = Self.registered[key] else { return nil }
            self.rawValue = key
            self.mediaType = .registered(registered.type, registered.subtype)
        }
    }
}

extension IANA.MediaTypes.Extension {
    public static let all: [Self] = registered.keys.compactMap { Self($0) }

    static let registered: [String: (type: String, subtype: String)] = [
        "pdf": ("application", "pdf"),
        "json": ("application", "json"),
        "xml": ("application", "xml"),
        "zip": ("application", "zip"),
        "gz": ("application", "gzip"),
        "tar": ("application", "x-tar"),
        "rtf": ("application", "rtf"),
        "doc": ("application", "msword"),
        "xls": ("application", "vnd.ms-excel"),
        "ppt": ("application", "vnd.ms-powerpoint"),
        "docx": ("application", "vnd.openxmlformats-officedocument.wordprocessingml.document"),
        "xlsx": ("application", "vnd.openxmlformats-officedocument.spreadsheetml.sheet"),
        "pptx": ("application", "vnd.openxmlformats-officedocument.presentationml.presentation"),
        "odt": ("application", "vnd.oasis.opendocument.text"),
        "ods": ("application", "vnd.oasis.opendocument.spreadsheet"),
        "odp": ("application", "vnd.oasis.opendocument.presentation"),
        "jpg": ("image", "jpeg"),
        "jpeg": ("image", "jpeg"),
        "jpe": ("image", "jpeg"),
        "png": ("image", "png"),
        "gif": ("image", "gif"),
        "tif": ("image", "tiff"),
        "tiff": ("image", "tiff"),
        "bmp": ("image", "bmp"),
        "webp": ("image", "webp"),
        "svg": ("image", "svg+xml"),
        "heic": ("image", "heic"),
        "heif": ("image", "heif"),
        "txt": ("text", "plain"),
        "text": ("text", "plain"),
        "csv": ("text", "csv"),
        "htm": ("text", "html"),
        "html": ("text", "html"),
        "md": ("text", "markdown"),
        "markdown": ("text", "markdown"),
        "ics": ("text", "calendar"),
        "vcf": ("text", "vcard"),
        "eml": ("message", "rfc822"),
        "mp3": ("audio", "mpeg"),
        "m4a": ("audio", "mp4"),
        "wav": ("audio", "wav"),
        "mp4": ("video", "mp4"),
        "mov": ("video", "quicktime"),
        "webm": ("video", "webm"),
        "css": ("text", "css"),
        "js": ("text", "javascript"),
        "mjs": ("text", "javascript"),
        "wasm": ("application", "wasm"),
        "webmanifest": ("application", "manifest+json"),
        "atom": ("application", "atom+xml"),
        "rss": ("application", "rss+xml"),
        "avif": ("image", "avif"),
        "ico": ("image", "x-icon"),
        "woff": ("font", "woff"),
        "woff2": ("font", "woff2"),
        "ttf": ("font", "ttf"),
        "otf": ("font", "otf"),
    ]
}

extension IETF.RFC.`6838`.MediaType {
    public init?(extension name: String) {
        guard let registered = IANA.MediaTypes.Extension(name) else { return nil }
        self = registered.mediaType
    }
}
