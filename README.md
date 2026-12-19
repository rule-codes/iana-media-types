# iana-media-types

Use this package when you have a file name and need its media type: which `Content-Type` to send for `report.pdf`, or how to label an attachment ending in `.docx`. Start from `IETF.RFC.6838.MediaType(extension: "pdf")`, which gives `application/pdf`, or from `IANA.MediaTypes.Extension("pdf")` when you want the extension as a value of its own. The media types are those of ietf-rfc-6838, and the package names the common ones as constants: `.json`, `.html`, `.png` and the others. The table covers the 42 extensions most files carry, as the "File extension(s)" field of each type's registration in IANA's Media Types registry (<https://www.iana.org/assignments/media-types>) names them, or the RFC that registers the type where the registration names none.

## Laws

- An extension is given without its dot and compared without regard to case: `"PDF"`, `"Pdf"` and `"pdf"` name the same extension, and its `rawValue` is `"pdf"`. `".pdf"` is no extension.
- An extension the table does not hold has no media type: the lookup gives nil, never a default such as `application/octet-stream`.
- Each extension names one media type. Where several registrations name the same extension, the table holds the one most files mean: `jpg`, `jpeg` and `jpe` are `image/jpeg`, `txt` and `text` are `text/plain`.
- `IANA.MediaTypes.Extension.all` holds every extension of the table, and the lookup of each gives the media type it holds.
