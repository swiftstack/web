//import class HTTP.Response
//import struct HTTP.Cookie
//import struct Foundation.Date
//
//public class CookiesMiddleware: Middleware {
//    public static let cookiesName: String = "swiftstack-cookies"
//
//    public static func chain(
//        with middleware: @Sendable @escaping (Context) async throws -> Void
//    ) -> @Sendable (Context) async throws -> Void {
//        return { context in
//            let storage = try context.services.resolve(CookiesStorage.self)
//
//            if let token = context.request.cookies[cookiesName],
//                let cookies = try storage.get(hash: token) {
//                    context.cookies = cookies
//            }
//
//            try await middleware(context)
//
//            guard context.cookies.hasChanges else {
//                return
//            }
//
//            guard context.cookies.count > 0 else {
//                try storage.delete(hash: context.cookies.hash)
//                context.response.cookies.append(SetCookie(
//                    name: cookiesName,
//                    value: "",
//                    expires: Date(timeIntervalSince1970: 0)))
//                return
//            }
//
//            try storage.upsert(cookies: context.cookies)
//            context.response.cookies.append(SetCookie(
//                name: cookiesName,
//                value: context.cookies.hash))
//        }
//    }
//}
//
//// FIXME:
//
//extension Array where Element == Cookie {
//    public subscript(_ name: String) -> String? {
//        get {
//            return first { $0.name == name }?.value
//        }
//        mutating set {
//            guard let index = firstIndex(where: { $0.name == name }) else {
//                if let newValue = newValue {
//                    self.append(Cookie(name: name, value: newValue))
//                }
//                return
//            }
//            if let newValue = newValue {
//                self[index] = Cookie(name: name, value: newValue)
//                return
//            } else {
//                self.remove(at: index)
//                return
//            }
//        }
//    }
//}
