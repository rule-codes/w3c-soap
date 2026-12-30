import Product_Macro

extension W3C.SOAP {

    @Memberwise
    public struct Fault<Detail> {

        public var code: String

        public var subcodes: [String] = []

        public var reason: String

        public var actor: String?

        public var node: String?

        public var detail: Detail?
    }
}

extension W3C.SOAP.Fault: Sendable where Detail: Sendable {}
extension W3C.SOAP.Fault: Equatable where Detail: Equatable {}
extension W3C.SOAP.Fault: Hashable where Detail: Hashable {}
