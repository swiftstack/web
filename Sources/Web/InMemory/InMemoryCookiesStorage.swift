//import struct HTTP.Cookie
//import Synchronization
//
//public final class InMemoryCookiesStorage: CookiesStorage, @unchecked Sendable {
//    private
//    var cookies: ThreadsafeDictionary<String, [String: SetCookie]> =  .init([:])
//
//    public static let shared = InMemoryCookiesStorage()
//
//    public init() {}
//
//    public func get(hash: String) throws -> Cookies? {
//        guard let values = cookies[hash] else {
//            return nil
//        }
//        return Cookies(hash: hash, values: values)
//    }
//
//    public func upsert(cookies: Cookies) throws {
//        self.cookies[cookies.hash] = cookies.values
//    }
//
//    public func delete(hash: String) throws {
//        self.cookies[hash] = nil
//    }
//}
//
//struct ThreadsafeDictionary<Key, Value>: ~Copyable
//where Key: Hashable & Sendable, Value: Sendable
//{
//    private let dictionary: Mutex<[Key: Value]>
//
//    init(_ dictionary: [Key: Value] = [:]) {
//        self.dictionary = .init(dictionary)
//    }
//
//    subscript(_ key: Key) -> Value? {
//        get {
//            dictionary.withLock { $0[key] }
//        }
//        set {
//            dictionary.withLock { $0[key] = newValue }
//        }
//    }
//}
