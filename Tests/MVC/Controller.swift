//import Testing
//@testable import MVC
//
//protocol StringResult: Inject {
//    var string: String { get }
//}
//
//extension StringResult {
//    var string: String {
//        // one two three four five six
//        return "\(Self.self)".dropFirst("TestService".count).lowercased()
//    }
//}
//
//protocol ServiceOne: StringResult {}
//protocol ServiceTwo: StringResult {}
//protocol ServiceThree: StringResult {}
//protocol ServiceFour: StringResult {}
//protocol ServiceFive: StringResult {}
//protocol ServiceSix: StringResult {}
//
//final class TestServiceOne: ServiceOne {}
//final class TestServiceTwo: ServiceTwo {}
//final class TestServiceThree: ServiceThree {}
//final class TestServiceFour: ServiceFour {}
//final class TestServiceFive: ServiceFive {}
//final class TestServiceSix: ServiceSix {}
//
//@Test("Injectable")
//func Injectable() async throws {
//    final class TestController: Controller, Inject {
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/", to: fetch)
//        }
//
//        func fetch() -> String {
//            return "fetch ok"
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        let application = Application()
//        try application.addController(TestController.self)
//
//        let request = Request(url: "/", method: .get)
//        let response = try await application.process(request)
//        #expect(try await response.readBody(as: UTF8.self) == "fetch ok")
//    }
//}
//
//@Test("InjectService")
//func InjectService() async throws {
//    final class TestController: Controller, InjectService {
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/", to: fetch)
//        }
//
//        let serviceOne: any ServiceOne
//
//        init(_ serviceOne: any ServiceOne) {
//            self.serviceOne = serviceOne
//        }
//
//        func fetch() -> String {
//            return serviceOne.string
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        try await Services.shared.register(
//            transient: TestServiceOne.self,
//            as: (any ServiceOne).self)
//
//        let application = Application()
//        try await application.addController(TestController.self)
//
//        let request = Request(url: "/", method: .get)
//        let response = try await application.process(request)
//        #expect(try await response.readBody(as: UTF8.self) == "one")
//    }
//}
//
//@Test("Inject2Services")
//func Inject2Services() async throws {
//    final class TestController: Controller, Inject2Services {
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/", to: fetch)
//        }
//
//        let serviceOne: any ServiceOne
//        let serviceTwo: any ServiceTwo
//
//        init(_ serviceOne: any ServiceOne, _ serviceTwo: any ServiceTwo) {
//            self.serviceOne = serviceOne
//            self.serviceTwo = serviceTwo
//        }
//
//        func fetch() -> String {
//            return [
//                serviceOne.string,
//                serviceTwo.string
//            ].joined(separator: " ")
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        try await Services.shared.register(
//            transient: TestServiceOne.self,
//            as: (any ServiceOne).self)
//        try await Services.shared.register(
//            transient: TestServiceTwo.self,
//            as: (any ServiceTwo).self)
//
//        let application = Application()
//        try await application.addController(TestController.self)
//
//        let request = Request(url: "/", method: .get)
//        let response = try await application.process(request)
//        #expect(try await response.readBody(as: UTF8.self) == "one two")
//    }
//}
//
//@Test("Inject3Services")
//func Inject3Services() async throws {
//    final class TestController: Controller, Inject3Services, @unchecked Sendable {
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/", to: fetch)
//        }
//
//        let serviceOne: any ServiceOne
//        let serviceTwo: any ServiceTwo
//        let serviceThree: any ServiceThree
//
//        init(
//            _ serviceOne: any ServiceOne,
//            _ serviceTwo: any ServiceTwo,
//            _ serviceThree: any ServiceThree
//        ) {
//            self.serviceOne = serviceOne
//            self.serviceTwo = serviceTwo
//            self.serviceThree = serviceThree
//        }
//
//        func fetch() -> String {
//            return [
//                serviceOne.string,
//                serviceTwo.string,
//                serviceThree.string
//            ].joined(separator: " ")
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        try await Services.shared.register(
//            transient: TestServiceOne.self,
//            as: (any ServiceOne).self)
//        try await Services.shared.register(
//            transient: TestServiceTwo.self,
//            as: (any ServiceTwo).self)
//        try await Services.shared.register(
//            transient: TestServiceThree.self,
//            as: (any ServiceThree).self)
//
//        let application = Application()
//        try await application.addController(TestController.self)
//
//        let request = Request(url: "/", method: .get)
//        let response = try await application.process(request)
//        #expect(try await response.readBody(as: UTF8.self) == "one two three")
//    }
//}
//
//@Test("Inject4Services")
//func Inject4Services() async throws {
//    final class TestController: Controller, Inject4Services {
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/", to: fetch)
//        }
//
//        let serviceOne: any ServiceOne
//        let serviceTwo: any ServiceTwo
//        let serviceThree: any ServiceThree
//        let serviceFour: any ServiceFour
//
//        init(
//            _ serviceOne: any ServiceOne,
//            _ serviceTwo: any ServiceTwo,
//            _ serviceThree: any ServiceThree,
//            _ serviceFour: any ServiceFour
//        ) {
//            self.serviceOne = serviceOne
//            self.serviceTwo = serviceTwo
//            self.serviceThree = serviceThree
//            self.serviceFour = serviceFour
//        }
//
//        func fetch() -> String {
//            return [
//                serviceOne.string,
//                serviceTwo.string,
//                serviceThree.string,
//                serviceFour.string,
//            ].joined(separator: " ")
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        try await Services.shared.register(
//            transient: TestServiceOne.self,
//            as: (any ServiceOne).self)
//        try await Services.shared.register(
//            transient: TestServiceTwo.self,
//            as: (any ServiceTwo).self)
//        try await Services.shared.register(
//            transient: TestServiceThree.self,
//            as: (any ServiceThree).self)
//        try await Services.shared.register(
//            transient: TestServiceFour.self,
//            as: (any ServiceFour).self)
//
//        let application = Application()
//        try await application.addController(TestController.self)
//
//        let request = Request(url: "/", method: .get)
//        let response = try await application.process(request)
//        let body = try await response.readBody(as: UTF8.self)
//        #expect(body == "one two three four")
//    }
//}
//
//@Test("Inject5Services")
//func Inject5Services() async throws {
//    final class TestController: Controller, Inject5Services {
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/", to: fetch)
//        }
//
//        let serviceOne: any ServiceOne
//        let serviceTwo: any ServiceTwo
//        let serviceThree: any ServiceThree
//        let serviceFour: any ServiceFour
//        let serviceFive: any ServiceFive
//
//        init(
//            _ serviceOne: any ServiceOne,
//            _ serviceTwo: any ServiceTwo,
//            _ serviceThree: any ServiceThree,
//            _ serviceFour: any ServiceFour,
//            _ serviceFive: any ServiceFive
//        ) {
//            self.serviceOne = serviceOne
//            self.serviceTwo = serviceTwo
//            self.serviceThree = serviceThree
//            self.serviceFour = serviceFour
//            self.serviceFive = serviceFive
//        }
//
//        func fetch() -> String {
//            return [
//                serviceOne.string,
//                serviceTwo.string,
//                serviceThree.string,
//                serviceFour.string,
//                serviceFive.string
//            ].joined(separator: " ")
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        try await Services.shared.register(
//            transient: TestServiceOne.self,
//            as: (any ServiceOne).self)
//        try await Services.shared.register(
//            transient: TestServiceTwo.self,
//            as: (any ServiceTwo).self)
//        try await Services.shared.register(
//            transient: TestServiceThree.self,
//            as: (any ServiceThree).self)
//        try await Services.shared.register(
//            transient: TestServiceFour.self,
//            as: (any ServiceFour).self)
//        try await Services.shared.register(
//            transient: TestServiceFive.self,
//            as: (any ServiceFive).self)
//
//        let application = Application()
//        try await application.addController(TestController.self)
//
//        let request = Request(url: "/", method: .get)
//        let response = try await application.process(request)
//        let body = try await response.readBody(as: UTF8.self)
//        #expect(body == "one two three four five")
//    }
//}
//
//@Test("Inject6Services")
//func Inject6Services() async throws {
//    final class TestController: Controller, Inject6Services {
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/", to: fetch)
//        }
//
//        let serviceOne: any ServiceOne
//        let serviceTwo: any ServiceTwo
//        let serviceThree: any ServiceThree
//        let serviceFour: any ServiceFour
//        let serviceFive: any ServiceFive
//        let serviceSix: any ServiceSix
//
//        init(
//            _ serviceOne: any ServiceOne,
//            _ serviceTwo: any ServiceTwo,
//            _ serviceThree: any ServiceThree,
//            _ serviceFour: any ServiceFour,
//            _ serviceFive: any ServiceFive,
//            _ serviceSix: any ServiceSix
//        ) {
//            self.serviceOne = serviceOne
//            self.serviceTwo = serviceTwo
//            self.serviceThree = serviceThree
//            self.serviceFour = serviceFour
//            self.serviceFive = serviceFive
//            self.serviceSix = serviceSix
//        }
//
//        func fetch() -> String {
//            return [
//                serviceOne.string,
//                serviceTwo.string,
//                serviceThree.string,
//                serviceFour.string,
//                serviceFive.string,
//                serviceSix.string
//            ].joined(separator: " ")
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        try await Services.shared.register(
//            transient: TestServiceOne.self,
//            as: (any ServiceOne).self)
//        try await Services.shared.register(
//            transient: TestServiceTwo.self,
//            as: (any ServiceTwo).self)
//        try await Services.shared.register(
//            transient: TestServiceThree.self,
//            as: (any ServiceThree).self)
//        try await Services.shared.register(
//            transient: TestServiceFour.self,
//            as: (any ServiceFour).self)
//        try await Services.shared.register(
//            transient: TestServiceFive.self,
//            as: (any ServiceFive).self)
//        try await Services.shared.register(
//            transient: TestServiceSix.self,
//            as: (any ServiceSix).self)
//
//        let application = Application()
//        try await application.addController(TestController.self)
//
//        let request = Request(url: "/", method: .get)
//        let response = try await application.process(request)
//        let body = try await response.readBody(as: UTF8.self)
//        #expect(body == "one two three four five six" )
//    }
//}
//
//@Test("InjectContext")
//func InjectContext() async throws {
//    final class TestController: Controller, InjectService {
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/", to: handler)
//        }
//
//        let context: Context
//
//        init(_ context: Context) {
//            self.context = context
//        }
//
//        func handler() -> String {
//            return context.request.headers["test context"] ?? "error"
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        let application = Application()
//        try await application.addController(TestController.self)
//
//        let request = Request(url: "/", method: .get)
//        request.headers["test context"] = "test context ok"
//
//        let response = try await application.process(request)
//        #expect(try await response.readBody(as: UTF8.self) == "test context ok")
//    }
//}
//
//@Test("InjectContextService")
//func InjectContextService() async throws {
//    final class TestController: Controller, Inject2Services {
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/", to: handler)
//        }
//
//        let context: Context
//        let serviceOne: any ServiceOne
//
//        init(_ context: Context, _ serviceOne: any ServiceOne) {
//            self.context = context
//            self.serviceOne = serviceOne
//        }
//
//        func handler() -> String {
//            let header = context.request.headers["test context"] ?? "error"
//            return [header, serviceOne.string].joined(separator: " ")
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        try await Services.shared.register(
//            transient: TestServiceOne.self,
//            as: (any ServiceOne).self)
//
//        let application = Application()
//        try await application.addController(TestController.self)
//
//        let request = Request(url: "/", method: .get)
//        request.headers["test context"] = "test context ok"
//
//        let response = try await application.process(request)
//        let body = try await response.readBody(as: UTF8.self)
//        #expect(body == "test context ok one")
//    }
//}
//
//@Test("ContextResponse")
//func ContextResponse() async throws {
//    final class TestController: Controller, InjectService {
//        static func setup(router: Router<TestController>) throws {
//            router.route(get: "/", to: handler)
//        }
//
//        let context: Context
//
//        init(_ context: Context) {
//            self.context = context
//        }
//
//        func handler() -> String {
//            context.response.headers["controller"] = "ok"
//            return "ok"
//        }
//    }
//
//    await #expect(throws: Never.self) {
//        let application = Application()
//        try await application.addController(TestController.self)
//
//        let request = Request(url: "/", method: .get)
//        request.headers["test context"] = "test context ok"
//
//        let response = try await application.process(request)
//        #expect(response.headers["controller"] == "ok")
//    }
//}
