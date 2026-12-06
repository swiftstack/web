//import Testing
//@testable import MVC
//
//@Test("Controller Middleware")
//func controllerMiddleware() async throws {
//    struct TestMiddleware: MVC.Middleware {
//        public static func chain(
//            with middleware: @Sendable @escaping (Context) async throws -> Void
//        ) -> @Sendable (Context) async throws -> Void {
//            return { context in
//                try await middleware(context)
//                context.response.body = .output("success")
//                context.response.headers["Custom-Header"] = "Middleware"
//            }
//        }
//    }
//
//    final class TestController: Controller, InjectService {
//        static var middleware: [any MVC.Middleware.Type] {
//            return [TestMiddleware.self]
//        }
//
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/middleware", to: handler)
//        }
//
//        let context: Context
//
//        init(_ context: Context) {
//            self.context = context
//        }
//
//        func handler() -> String {
//            context.response.headers["Controller"] = "OK"
//            return "error"
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        let application = Application()
//        try await application.addController(TestController.self)
//
//        let request = Request(url: "/middleware", method: .get)
//        let response = try await application.process(request)
//
//        #expect(response.headers["Custom-Header"] == "Middleware")
//    }
//}
//
//@Test("MiddlewareOrder")
//func MiddlewareOrder() async throws {
//    struct FirstMiddleware: MVC.Middleware {
//        public static func chain(
//            with middleware: @Sendable @escaping (Context) async throws -> Void
//        ) -> @Sendable (Context) async throws -> Void {
//            return { context in
//                try await middleware(context)
//                context.response.headers["Middleware"] = "first"
//                context.response.headers["FirstMiddleware"] = "true"
//            }
//        }
//    }
//
//    struct SecondMiddleware: MVC.Middleware {
//        public static func chain(
//            with middleware: @Sendable @escaping (Context) async throws -> Void
//        ) -> @Sendable (Context) async throws -> Void {
//            return { context in
//                try await middleware(context)
//                context.response.headers["Middleware"] = "second"
//                context.response.headers["SecondMiddleware"] = "true"
//            }
//        }
//    }
//
//    final class TestController: Controller, InjectService {
//        static var middleware: [any MVC.Middleware.Type] {
//            return [FirstMiddleware.self, SecondMiddleware.self]
//        }
//
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/middleware", to: handler)
//        }
//
//        let context: Context
//
//        init(_ context: Context) {
//            self.context = context
//        }
//
//        func handler() -> String {
//            context.response.headers["Controller"] = "OK"
//            return "error"
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        let application = Application()
//        try await application.addController(TestController.self)
//
//        let request = Request(url: "/middleware", method: .get)
//        let response = try await application.process(request)
//
//        #expect(response.headers["FirstMiddleware"] == "true")
//        #expect(response.headers["SecondMiddleware"] == "true")
//        #expect(response.headers["Middleware"] == "first")
//    }
//}
