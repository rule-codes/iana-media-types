public import RFC_9110

extension IANA.MediaTypes {
    /// A file extension that a media type registration names in its "File extension(s)" field (or the RFC that
    /// registers the type names), given without its dot and in lower case.
    public struct Extension: Sendable, Hashable {
        /// The extension's text, lower case and without its dot.
        public let rawValue: String

        /// The media type whose registration names this extension.
        public let mediaType: IETF.RFC.`9110`.MediaType

        /// The registered extension `name`, compared without regard to case and given without its dot; nil for an
        /// extension no registration below names.
        public init?(_ name: some StringProtocol) {
            let key = String(name).lowercased()
            guard let registered = Self.registered[key] else { return nil }
            self.rawValue = key
            self.mediaType = IETF.RFC.`9110`.MediaType(registered.type, registered.subtype)
        }

        /// Every extension this package knows, in no particular order.
        public static var all: [Self] { registered.keys.compactMap { Self($0) } }

        /// File extensions and the media type each names, as the IANA media type registrations give them in their
        /// "File extension(s)" field (or the RFC that registers the type).
        static let registered: [String: (type: String, subtype: String)] = [
            "pdf": ("application", "pdf"),
            "json": ("application", "json"),
            "xml": ("application", "xml"),
            "zip": ("application", "zip"),
            "gz": ("application", "gzip"),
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
        ]
    }
}

extension IETF.RFC.`9110`.MediaType {
    /// The media type whose registration names `extension` as its file extension, compared without regard to case and
    /// given without its dot; nil for an extension no registration names.
    public init?(extension name: String) {
        guard let registered = IANA.MediaTypes.Extension(name) else { return nil }
        self = registered.mediaType
    }
}
