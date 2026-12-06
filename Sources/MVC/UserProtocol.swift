public protocol UserProtocol: Codable, Sendable {
    var name: String { get }
    var claims: [String] { get }
}

public extension UserProtocol {
    var claims: [String] {
        return []
    }
}
