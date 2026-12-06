//import Testing
//@testable import MVC
//@testable import Web
//
//private final class TestController: Controller, InjectService {
//    let context: Context
//
//    init(_ context: Context) {
//        self.context = context
//    }
//
//    static func setup(router: Router<TestController>) throws {
//        router.route(get: "/", to: index)
//        router.route(post: "/", to: post)
//    }
//
//    func index() -> String {
//        return context.cookies[AntiForgeryMiddleware.tokenCookieName]
//            ?? "error"
//    }
//
//    func post() -> String {
//        return "post ok"
//    }
//}
//
//func makeApplication() async throws -> Application {
//    try await Services.shared.register(
//        singleton: InMemoryCookiesStorage.self,
//        as: (any CookiesStorage).self)
//
//    let application = Application(middleware: [
//        CookiesMiddleware.self,
//        AntiForgeryMiddleware.self])
//    try await application.addController(TestController.self)
//
//    return application
//}
//
//@Test("Token")
//func Token() async throws {
//    let application = try await makeApplication()
//    let request = Request(url: "/", method: .get)
//    let response = try await application.process(request)
//    #expect(response.status == .ok)
//    #expect(try await response.readBody(as: UTF8.self).isEmpty == false)
//    #expect(try await response.readBody(as: UTF8.self) != "error")
//}
//
//@Test("PostWithoutTokens")
//func PostWithoutTokens() async throws {
//    let application = try await makeApplication()
//    let request = Request(url: "/", method: .post)
//    let response = try await application.process(request)
//    #expect(response.status == .badRequest)
//    #expect(try await response.readBody(as: UTF8.self).isEmpty)
//}
//
//@Test("PostWithSingleToken")
//func PostWithSingleToken() async throws {
//    let application = try await makeApplication()
//
//    let initialResponse = try await application.process(
//        Request(url: "/", method: .get))
//
//    let request = Request(url: "/", method: .post)
//    request.cookies = initialResponse.cookies.map { $0.cookie }
//    let response = try await application.process(request)
//
//    #expect(response.status == .badRequest)
//    #expect(try await response.readBody(as: UTF8.self).isEmpty)
//}
//
//@Test("PostWithTokens")
//func PostWithTokens() async throws {
//    let application = try await makeApplication()
//
//    let initialResponse = try await application.process(
//        Request(url: "/", method: .get))
//
//    let request = Request(url: "/", method: .post)
//    request.cookies = initialResponse.cookies.map { $0.cookie }
//    let body = try await initialResponse.readBody(as: UTF8.self)
//    request.headers["X-CSRF-Token"] = body
//    let response = try await application.process(request)
//    #expect(response.status == .ok)
//    #expect(try await response.readBody(as: UTF8.self) == "post ok")
//}
