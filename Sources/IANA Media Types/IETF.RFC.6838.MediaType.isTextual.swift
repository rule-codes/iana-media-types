public import IETF_RFC_6838

extension IETF.RFC.`6838`.MediaType {

    public var isTextual: Bool {
        type == .text || [Self.json.subtype, Self.xmlApp.subtype].contains { $0 == subtype || $0 == suffix }
    }
}
