import IANA_Media_Types
import Testing

@Suite
struct Test {}

extension Test {
    @Suite
    struct Extension {
        @Test
        func `a registered extension names its media type`() {
            #expect(IETF.RFC.`9110`.MediaType(extension: "pdf") == IETF.RFC.`9110`.MediaType("application", "pdf"))
            #expect(IETF.RFC.`9110`.MediaType(extension: "jpg") == IETF.RFC.`9110`.MediaType("image", "jpeg"))
            #expect(IETF.RFC.`9110`.MediaType(extension: "md") == IETF.RFC.`9110`.MediaType("text", "markdown"))
            #expect(IETF.RFC.`9110`.MediaType(extension: "eml") == IETF.RFC.`9110`.MediaType("message", "rfc822"))
            #expect(
                IETF.RFC.`9110`.MediaType(extension: "docx")
                    == IETF.RFC.`9110`.MediaType("application", "vnd.openxmlformats-officedocument.wordprocessingml.document")
            )
        }

        @Test
        func `an extension is compared without regard to case`() {
            #expect(IETF.RFC.`9110`.MediaType(extension: "PDF") == IETF.RFC.`9110`.MediaType("application", "pdf"))
            #expect(IETF.RFC.`9110`.MediaType(extension: "Html") == IETF.RFC.`9110`.MediaType("text", "html"))
        }

        @Test
        func `an extension no registration names has no media type`() {
            #expect(IETF.RFC.`9110`.MediaType(extension: "unknownextension") == nil)
            #expect(IETF.RFC.`9110`.MediaType(extension: "") == nil)
            #expect(IETF.RFC.`9110`.MediaType(extension: ".pdf") == nil)
        }
    }
}

extension Test {
    @Suite
    struct Registry {
        @Test
        func `an extension keeps its text in lower case`() throws {
            let pdf = try #require(IANA.MediaTypes.Extension("PDF"))
            #expect(pdf.rawValue == "pdf")
            #expect(pdf.mediaType == IETF.RFC.`9110`.MediaType("application", "pdf"))
        }

        @Test
        func `every known extension names the media type its lookup gives`() {
            #expect(!IANA.MediaTypes.Extension.all.isEmpty)
            for known in IANA.MediaTypes.Extension.all {
                #expect(IETF.RFC.`9110`.MediaType(extension: known.rawValue) == known.mediaType)
            }
        }
    }
}
