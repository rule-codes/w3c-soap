extension W3C.SOAP {

    public struct Fault<Detail> {

        public var code: String

        public var subcodes: [String]

        public var reason: String

        public var actor: String?

        public var node: String?

        public var detail: Detail?

        public init(
            code: String,
            subcodes: [String] = [],
            reason: String,
            actor: String? = nil,
            node: String? = nil,
            detail: Detail? = nil
        ) {
            self.code = code
            self.subcodes = subcodes
            self.reason = reason
            self.actor = actor
            self.node = node
            self.detail = detail
        }
    }
}

extension W3C.SOAP.Fault: Sendable where Detail: Sendable {}
extension W3C.SOAP.Fault: Equatable where Detail: Equatable {}
extension W3C.SOAP.Fault: Hashable where Detail: Hashable {}
