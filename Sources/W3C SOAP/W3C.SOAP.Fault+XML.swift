public import XML

extension W3C.SOAP.Fault where Detail: XML.Coded & Sendable {

    public init?(envelope: XML) throws(XML.Error) {
        guard let body = envelope.children.first["Body"], let fault = body.children.first["Fault"] else { return nil }
        self = try fault.children.first["faultcode"] == nil ? Self(latest: fault) : Self(earliest: fault)
    }

    private init(earliest fault: XML) throws(XML.Error) {
        let text = { (name: String) in fault.children.first[name].map { String($0) } }
        self.init(
            code: text("faultcode") ?? "",
            reason: text("faultstring") ?? "",
            actor: text("faultactor"),
            detail: try fault.children.first["detail"].map { detail throws(XML.Error) in try Detail(xml: detail) }
        )
    }

    private init(latest fault: XML) throws(XML.Error) {
        guard var code = fault.children.first["Code"] else { throw .elementNotFound(name: "Code") }
        var codes: [String] = []
        while true {
            guard let value = code.children.first["Value"] else { throw .elementNotFound(name: "Value") }
            codes.append(String(value))
            guard let subcode = code.children.first["Subcode"] else { break }
            code = subcode
        }
        self.init(
            code: codes[0],
            subcodes: Array(codes.dropFirst()),
            reason: fault.children.first["Reason"]?.children.first["Text"].map { String($0) } ?? "",
            actor: fault.children.first["Role"].map { String($0) },
            node: fault.children.first["Node"].map { String($0) },
            detail: try fault.children.first["Detail"].map { detail throws(XML.Error) in try Detail(xml: detail) }
        )
    }

    public func envelope(in edition: W3C.SOAP.Edition) throws(XML.Error) -> XML {
        var fault = XML(W3C.SOAP.Edition.tag("Fault"))
        switch edition {
        case .v1_1:
            fault.append(.element("faultcode", text: code))
            fault.append(.element("faultstring", text: reason))
            if let actor { fault.append(.element("faultactor", text: actor)) }
            if let detail { fault.append(try detail.xml(as: "detail")) }

        case .v1_2:
            fault.append(try Self.code([code] + subcodes, as: "Code"))
            var text = try reason.xml(as: W3C.SOAP.Edition.tag("Text"))
            try XML.Member(attribute: XML.Tag("lang", prefix: "xml"), String.markup).write("en", into: &text)
            var stated = XML(W3C.SOAP.Edition.tag("Reason"))
            stated.append(text)
            fault.append(stated)
            if let node { fault.append(try node.xml(as: W3C.SOAP.Edition.tag("Node"))) }
            if let actor { fault.append(try actor.xml(as: W3C.SOAP.Edition.tag("Role"))) }
            if let detail { fault.append(try detail.xml(as: W3C.SOAP.Edition.tag("Detail"))) }
        }
        var body = XML(edition.body)
        body.append(fault)
        var envelope = XML(edition.envelope)
        envelope.append(body)
        return envelope
    }

    private static func code(_ codes: [String], as name: StaticString) throws(XML.Error) -> XML {
        var element = XML(W3C.SOAP.Edition.tag(name))
        element.append(try codes[0].xml(as: W3C.SOAP.Edition.tag("Value")))
        if codes.count > 1 { element.append(try code(Array(codes.dropFirst()), as: "Subcode")) }
        return element
    }
}
