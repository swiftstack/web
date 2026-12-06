//import class HTTP.Response
//
//public final class CookieAuthorization:
//    AuthorizationProtocol,
//    InjectService,
//    @unchecked Sendable
//{
//    static let userCookieName = "swiftstack-user"
//
//    let repository: UserRepository
//
//    public init(_ repository: UserRepository) {
//        self.repository = repository
//    }
//
//    public func authenticate(context: consuming Context) throws {
//        let cookieName = Self.userCookieName
//        guard let userId = context.cookies[cookieName] else {
//            context.user = nil
//            return
//        }
//        context.user = try repository.get(id: userId)
//    }
//
//    public func loginRequired(context: consuming Context) {
//        context.response = Response(status: .unauthorized)
//    }
//
//    public func accessDenied(context: consuming Context) {
//        context.response = Response(status: .unauthorized)
//    }
//}
