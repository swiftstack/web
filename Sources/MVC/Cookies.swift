import HTTP
import struct Foundation.UUID

public struct Cookies: Sendable {
    public let hash: String
    public private(set) var values: [String: SetCookie]
    public private(set) var hasChanges = false

    public var count: Int {
        return values.count
    }

    public init() {
        self.hash = UUID().uuidString
        self.values = [:]
    }

    public init(hash: String, values: [String: SetCookie]) {
        self.hash = hash
        self.values = values
    }

    public subscript(setCookie name: String) -> SetCookie? {
        get {
            return values[name]
        }
        set {
            self.hasChanges = true
            values[name] = newValue
        }
    }

    public subscript(_ name: String) -> String? {
        get {
            return values[name]?.cookie.value
        }
        set {
            self.hasChanges = true
            guard let newValue = newValue else {
                values[name] = nil
                return
            }
            values[name] = SetCookie(name: name, value: newValue)
        }
    }
}
