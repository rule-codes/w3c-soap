import Testing
import W3C_SOAP
import XML

@Suite
struct `W3C.SOAP.Fault Tests` {

    typealias Fault = W3C.SOAP.Fault<String>

    @Test
    func `a fault of SOAP 1_1 is read with its code, reason, actor and detail`() throws {
        let text = """
            <s:Envelope xmlns:s="http://schemas.xmlsoap.org/soap/envelope/"><s:Body><s:Fault>\
            <faultcode>s:Client</faultcode><faultstring>No such order</faultstring><faultactor>urn:shop</faultactor><detail>7</detail>\
            </s:Fault></s:Body></s:Envelope>
            """
        let fault = try #require(try Fault(envelope: XML.parse(text).root))
        #expect(fault == .init(code: "s:Client", reason: "No such order", actor: "urn:shop", detail: "7"))
    }

    @Test
    func `a fault of SOAP 1_2 is read with its subcodes`() throws {
        let text = """
            <e:Envelope xmlns:e="http://www.w3.org/2003/05/soap-envelope"><e:Body><e:Fault>\
            <e:Code><e:Value>e:Sender</e:Value><e:Subcode><e:Value>m:Gone</e:Value></e:Subcode></e:Code>\
            <e:Reason><e:Text xml:lang="en">Gone</e:Text></e:Reason><e:Node>urn:n</e:Node><e:Role>urn:r</e:Role></e:Fault></e:Body></e:Envelope>
            """
        let fault = try #require(try Fault(envelope: XML.parse(text).root))
        #expect(fault == .init(code: "e:Sender", subcodes: ["m:Gone"], reason: "Gone", actor: "urn:r", node: "urn:n"))
    }

    @Test(arguments: W3C.SOAP.Edition.allCases)
    func `a fault that is written is read back`(_ edition: W3C.SOAP.Edition) throws {
        var fault = Fault(code: "soap:Server", reason: "a < b", actor: "urn:r", detail: "x")
        if edition == .v1_2 { (fault.subcodes, fault.node) = (["m:A", "m:B"], "urn:n") }
        let envelope = try fault.envelope(in: edition)
        #expect(try Fault(envelope: XML.parse(envelope.serialize()).root) == fault)
    }

    @Test
    func `a fault is written as its edition states it`() throws {
        #expect(
            try Fault(code: "soap:Client", reason: "No").envelope(in: .v1_1).serialize()
                == #"<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/"><soap:Body><soap:Fault><faultcode>soap:Client</faultcode><faultstring>No</faultstring></soap:Fault></soap:Body></soap:Envelope>"#
        )
    }

    @Test
    func `an envelope without a fault holds none`() throws {
        #expect(try Fault(envelope: "<Envelope><Body><Order/></Body></Envelope>") == nil)
        #expect(throws: XML.Error.self) { try Fault(envelope: "<Envelope><Body><Fault/></Body></Envelope>") }
    }

    @Test
    func `an edition is known by its namespace`() {
        for edition in W3C.SOAP.Edition.allCases { #expect(W3C.SOAP.Edition(namespace: edition.namespace.value) == edition) }
        #expect(W3C.SOAP.Edition(namespace: "urn:x") == nil)
    }

    @Test(arguments: W3C.SOAP.Edition.allCases)
    func `a header and a body are elements of the envelope's prefix`(_ edition: W3C.SOAP.Edition) {
        #expect(edition.header == XML.Tag("Header", prefix: "soap"))
        #expect(edition.body == XML.Tag("Body", prefix: "soap"))
    }
}
