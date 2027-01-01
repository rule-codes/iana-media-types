import IANA_Media_Types
import Testing

extension IANA.MediaTypes.Extension {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct `Edge Case` {}
    }
}

extension IANA.MediaTypes.Extension.Test.Unit {
    @Test
    func `a registered extension names its media type`() throws {
        #expect(IETF.RFC.`6838`.MediaType(extension: "pdf") == (try IETF.RFC.`6838`.MediaType("application/pdf")))
        #expect(IETF.RFC.`6838`.MediaType(extension: "jpg") == (try IETF.RFC.`6838`.MediaType("image/jpeg")))
        #expect(IETF.RFC.`6838`.MediaType(extension: "md") == (try IETF.RFC.`6838`.MediaType("text/markdown")))
        #expect(IETF.RFC.`6838`.MediaType(extension: "eml") == (try IETF.RFC.`6838`.MediaType("message/rfc822")))
        #expect(
            IETF.RFC.`6838`.MediaType(extension: "docx")
                == (try IETF.RFC.`6838`.MediaType("application/vnd.openxmlformats-officedocument.wordprocessingml.document"))
        )
    }

    @Test
    func `an extension keeps its text in lower case`() throws {
        let pdf = try #require(IANA.MediaTypes.Extension("PDF"))
        #expect(pdf.rawValue == "pdf")
        #expect(pdf.mediaType == (try IETF.RFC.`6838`.MediaType("application/pdf")))
    }

    @Test
    func `every known extension names the media type its lookup gives`() {
        #expect(!IANA.MediaTypes.Extension.all.isEmpty)
        for known in IANA.MediaTypes.Extension.all {
            #expect(IETF.RFC.`6838`.MediaType(extension: known.rawValue) == known.mediaType)
        }
    }
}

extension IANA.MediaTypes.Extension.Test.Unit {
    @Test(arguments: [
        ("css", "text/css"), ("js", "text/javascript"), ("mjs", "text/javascript"), ("wasm", "application/wasm"),
        ("webmanifest", "application/manifest+json"), ("woff2", "font/woff2"), ("ico", "image/x-icon"),
    ])
    func `an extension a web site serves names its media type`(name: String, type: String) throws {
        #expect(IETF.RFC.`6838`.MediaType(extension: name) == (try IETF.RFC.`6838`.MediaType(type)))
    }
}

extension IANA.MediaTypes.Extension.Test.`Edge Case` {
    @Test
    func `an extension is compared without regard to case`() throws {
        #expect(IETF.RFC.`6838`.MediaType(extension: "PDF") == (try IETF.RFC.`6838`.MediaType("application/pdf")))
        #expect(IETF.RFC.`6838`.MediaType(extension: "Html") == (try IETF.RFC.`6838`.MediaType("text/html")))
    }

    @Test
    func `an extension no registration names has no media type`() {
        #expect(IETF.RFC.`6838`.MediaType(extension: "unknownextension") == nil)
        #expect(IETF.RFC.`6838`.MediaType(extension: "") == nil)
        #expect(IETF.RFC.`6838`.MediaType(extension: ".pdf") == nil)
    }
}

extension IANA.MediaTypes.Extension.Test.Unit {
    @Test
    func `a registered constant is its media type`() throws {
        #expect(IETF.RFC.`6838`.MediaType.json == (try IETF.RFC.`6838`.MediaType("application/json")))
        #expect(IETF.RFC.`6838`.MediaType.svg.suffix?.rawValue == "xml")
        #expect(IETF.RFC.`6838`.MediaType.tar == (try IETF.RFC.`6838`.MediaType("application/x-tar")))
        #expect(IETF.RFC.`6838`.MediaType(extension: "tar") == .tar)
        #expect(IETF.RFC.`6838`.MediaType.feedJSON == (try IETF.RFC.`6838`.MediaType("application/feed+json")))
    }
}

extension IANA.MediaTypes.Extension.Test.Unit {
    @Test
    func `text, JSON and XML are textual`() throws {
        for name in ["text/csv", "application/json", "application/problem+json", "application/xml", "image/svg+xml"] {
            #expect(try IETF.RFC.`6838`.MediaType(name).isTextual)
        }
        for name in ["application/octet-stream", "application/zip", "image/png"] {
            #expect(try !IETF.RFC.`6838`.MediaType(name).isTextual)
        }
    }
}
