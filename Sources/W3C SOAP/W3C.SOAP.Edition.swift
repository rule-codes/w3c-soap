public import XML

extension W3C.SOAP {

    public enum Edition: String, Sendable, Hashable, CaseIterable {

        case v1_1 = "1.1"

        case v1_2 = "1.2"
    }
}

extension W3C.SOAP.Edition {

    public init?(namespace: String) {
        guard let edition = Self.allCases.first(where: { $0.namespace.value == namespace }) else { return nil }
        self = edition
    }

    public var namespace: IETF.RFC.`3987`.IRI {
        switch self {
        case .v1_1: "http://schemas.xmlsoap.org/soap/envelope/"
        case .v1_2: "http://www.w3.org/2003/05/soap-envelope"
        }
    }

    public var envelope: XML.Tag { XML.Tag("Envelope", prefix: "soap", namespace: namespace) }

    public var header: XML.Tag { Self.tag("Header") }

    public var body: XML.Tag { Self.tag("Body") }

    static func tag(_ name: StaticString) -> XML.Tag { XML.Tag(name, prefix: "soap") }
}
