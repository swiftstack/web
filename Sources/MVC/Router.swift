//import HTTP
//
//// FIXME:
//public class Router<T: Controller>: @unchecked Sendable {
//    let basePath: String
//    @usableFromInline let middleware: [Middleware.Type]
//    @usableFromInline let authorization: Authorization
//    var constructor: @Sendable (Context) throws -> T
//    let services: Services
//
//    public typealias Route = MVC.Application.Route
//    public typealias MethodSet = HTTP.Router.MethodSet
//
//    var routes: [Route] = []
//
//    public init(
//        basePath: String,
//        middleware: [Middleware.Type],
//        authorization: Authorization,
//        services: Services,
//        controllerConstructor constructor: @Sendable @escaping (Context) throws -> T
//    ) {
//        self.basePath = basePath
//        self.middleware = middleware
//        self.authorization = authorization
//        self.constructor = constructor
//        self.services = services
//    }
//
//    func chainMiddleware(
//        _ middleware: [Middleware.Type],
//        with handler: @Sendable @escaping (Context) async throws -> Void
//    ) -> @Sendable (Context) async throws -> Void {
//        var handler = handler
//        for next in middleware.reversed() {
//            handler = next.chain(with: handler)
//        }
//        return handler
//    }
//
//    public func registerRoute(
//        path: String,
//        methods: MethodSet,
//        handler: @escaping RequestHandler
//    ) {
//        routes.append(Route(
//            path: path,
//            methods: methods,
//            handler: handler
//        ))
//    }
//
//    // Boilerplate for convenience routes:
//    //
//    // available handlers:
//    //
//    // () -> ApiResult
//    // () -> Encodable
//    // () -> Void
//    // (URLMatch or Model) -> ApiResult
//    // (URLMatch or Model) -> Encodable
//    // (URLMatch or Model) -> Void
//    // (URLMatch, Model) -> ApiResult
//    // (URLMatch, Model) -> Encodable
//    // (URLMatch, Model) -> Void
//    //
//    // pseudocode:
//    //
//    // application.route { request, ... in
//    //     let context = Context(request: request, services: self.services)
//    //
//    //     let response = callMiddlewareChain(last: { context in
//    //         let controller = try self.constructor(context)
//    //         let handler = handlerConstructor(controller)
//    //
//    //         let result = controllerHandler(...)
//    //
//    //         let request = context.request
//    //         let response = context.response
//    //         try Coder.updateRespone(response, for: request, encoding: result)
//    //         return response
//    //     })
//    //     return context.response
//    // }
//
//    // MARK: No arguments
//
//    @usableFromInline
//    func makeMiddleware(
//        for path: String,
//        wrapping accessor: @Sendable @escaping (T) -> () async throws -> ApiResult
//    ) -> @Sendable (Context) async throws -> Void {
//        return { context in
//            let controller = try self.constructor(context)
//            let handler = accessor(controller)
//            let result = try await handler()
//            try await Coder.updateRespone(
//                context.response, for: context.request, with: result)
//        }
//    }
//
//    @usableFromInline
//    func makeMiddleware(
//        for path: String,
//        wrapping accessor: @Sendable @escaping (T) -> () async throws -> Encodable
//    ) -> @Sendable (Context) async throws -> Void {
//        return { context in
//            let controller = try self.constructor(context)
//            let handler = accessor(controller)
//            let result = try await handler()
//            switch result {
//            case let value as (Any?) where value == nil:
//                await context.response.status = .noContent
//                await context.response.body = .output([])
//            default:
//                try await Coder.updateRespone(
//                    context.response,
//                    for: context.request,
//                    with: .object(result))
//            }
//        }
//    }
//
//    @usableFromInline
//    func makeMiddleware(
//        for path: String,
//        wrapping accessor: @Sendable @escaping (T) -> () async throws -> Void
//    ) -> @Sendable (Context) async throws -> Void {
//        return { context in
//            let controller = try self.constructor(context)
//            let handler = accessor(controller)
//            try await handler()
//        }
//    }
//
//    // MARK: One argument, URLMatch or Model
//
//    @usableFromInline
//    func makeMiddleware<Model: Decodable & Sendable>(
//        for path: String,
//        wrapping accessor: @Sendable @escaping (T) -> (Model) async throws -> ApiResult
//    ) -> @Sendable (Context) async throws -> Void {
//        let urlMatcher = URLParamMatcher(path)
//
//        if urlMatcher.params.count > 0 {
//            return { context in
//                let controller = try self.constructor(context)
//                let handler = accessor(controller)
//
//                let request = context.request
//                let response = await context.response
//
//                let values = urlMatcher.match(from: context.request.url.path)
//                let match = try Model(from: KeyValueDecoder(values))
//                let result = try await handler(match)
//                try await Coder.updateRespone(
//                    response,
//                    for: request,
//                    with: result)
//            }
//        } else {
//            return { context in
//                let controller = try self.constructor(context)
//                let handler = accessor(controller)
//
//                let request = context.request
//                let response = await context.response
//
//                let model = try await Coder.decode(Model.self, from: request)
//                let result = try await handler(model)
//                try await Coder.updateRespone(
//                    response,
//                    for: request,
//                    with: result)
//            }
//        }
//    }
//
//    @usableFromInline
//    func makeMiddleware<Model: Decodable & Sendable>(
//        for path: String,
//        wrapping accessor: @Sendable @escaping (T) -> (Model) async throws -> Encodable
//    ) -> @Sendable (Context) async throws -> Void {
//        let urlMatcher = URLParamMatcher(path)
//
//        if urlMatcher.params.count > 0 {
//            return { context in
//                let controller = try self.constructor(context)
//                let handler = accessor(controller)
//
//                let values = urlMatcher.match(from: context.request.url.path)
//                let match = try Model(from: KeyValueDecoder(values))
//                let result = try await handler(match)
//                switch result {
//                case let value as (Any?) where value == nil:
//                    await context.response.status = .noContent
//                    await context.response.body = .output([])
//                default:
//                    try await Coder.updateRespone(
//                        context.response,
//                        for: context.request,
//                        with: .object(result))
//                }
//            }
//        } else {
//            return { context in
//                let controller = try self.constructor(context)
//                let handler = accessor(controller)
//
//                let model = try await Coder.decode(Model.self, from: context.request)
//                let result = try await handler(model)
//                switch result {
//                case let value as (Any?) where value == nil:
//                    await context.response.status = .noContent
//                    await context.response.body = .output([])
//                default:
//                    try await Coder.updateRespone(
//                        context.response,
//                        for: context.request,
//                        with: .object(result))
//                }
//            }
//        }
//    }
//
//    @usableFromInline
//    func makeMiddleware<Model: Decodable & Sendable>(
//        for path: String,
//        wrapping accessor: @Sendable @escaping (T) -> (Model) async throws -> Void
//    ) -> @Sendable (Context) async throws -> Void {
//        let urlMatcher = URLParamMatcher(path)
//
//        if urlMatcher.params.count > 0 {
//            return { context in
//                let controller = try self.constructor(context)
//                let handler = accessor(controller)
//
//                let values = urlMatcher.match(from: context.request.url.path)
//                let match = try Model(from: KeyValueDecoder(values))
//                try await handler(match)
//            }
//        } else {
//            return { context in
//                let controller = try self.constructor(context)
//                let handler = accessor(controller)
//
//                let request = context.request
//
//                let model = try await Coder.decode(Model.self, from: request)
//                try await handler(model)
//            }
//        }
//    }
//
//    @usableFromInline
//    func makeMiddleware<Match: Decodable & Sendable, Model: Decodable & Sendable>(
//        for path: String,
//        wrapping accessor: @Sendable @escaping (T) -> (Match, Model) async throws -> ApiResult
//    ) -> @Sendable (Context) async throws -> Void {
//        let urlMatcher = URLParamMatcher(path)
//
//        guard urlMatcher.params.count > 0 else {
//            fatalError("invalid url mask, more than 0 arguments were expected")
//        }
//
//        return { context in
//            let controller = try self.constructor(context)
//            let handler = accessor(controller)
//
//            let request = context.request
//            let response = await context.response
//
//            let values = urlMatcher.match(from: request.url.path)
//            let match = try Match(from: KeyValueDecoder(values))
//            let model = try await Coder.decode(Model.self, from: request)
//            let result = try await handler(match, model)
//            try await Coder.updateRespone(response, for: request, with: result)
//        }
//    }
//
//    @usableFromInline
//    func makeMiddleware<Match: Decodable & Sendable, Model: Decodable & Sendable>(
//        for path: String,
//        wrapping accessor: @Sendable @escaping (T) -> (Match, Model) async throws -> Encodable
//    ) -> @Sendable (Context) async throws -> Void {
//        let urlMatcher = URLParamMatcher(path)
//
//        guard urlMatcher.params.count > 0 else {
//            fatalError("invalid url mask, more than 0 arguments were expected")
//        }
//
//        return { context in
//            let controller = try self.constructor(context)
//            let handler = accessor(controller)
//
//            let request = context.request
//            let response = await context.response
//
//            let values = urlMatcher.match(from: request.url.path)
//            let match = try Match(from: KeyValueDecoder(values))
//            let model = try await Coder.decode(Model.self, from: request)
//            let result = try await handler(match, model)
//            try await Coder.updateRespone(
//                response,
//                for: request,
//                with: .object(result))
//        }
//    }
//
//    @usableFromInline
//    func makeMiddleware<URLMatch: Decodable & Sendable, Model: Decodable & Sendable>(
//        for path: String,
//        wrapping accessor: @Sendable @escaping (T) -> (URLMatch, Model) async throws -> Void
//    ) -> @Sendable (Context) async throws -> Void {
//        let urlMatcher = URLParamMatcher(path)
//
//        guard urlMatcher.params.count > 0 else {
//            fatalError("invalid url mask, more than 0 arguments were expected")
//        }
//
//        return { context in
//            let controller = try self.constructor(context)
//            let handler = accessor(controller)
//
//            let values = urlMatcher.match(from: context.request.url.path)
//            let match = try URLMatch(from: KeyValueDecoder(values))
//            let model = try await Coder.decode(Model.self, from: context.request)
//            try await handler(match, model)
//        }
//    }
//
//    // controller handler <-> http handler
//
//    @usableFromInline
//    func makeHandler(
//        through middleware: [Middleware.Type],
//        to handler: @Sendable @escaping (Context) async throws -> Void,
//        authorize authorization: Authorization
//    ) -> RequestHandler {
//        let middleware = self.middleware + middleware
//        let chain = chainMiddleware(middleware, with: handler)
//
//        return { (request: Request) async throws -> Response in
//            let context = Context(
//                request: request,
//                authorization: authorization,
//                services: self.services)
//            try await chain(context)
//            return await context.response
//        }
//    }
//
//    // MARK: Base routes
//
//    @inlinable
//    public func route(
//        path: String,
//        methods: MethodSet,
//        authorization: Authorization?,
//        middleware: [Middleware.Type] = [],
//        handler: @Sendable @escaping (T) -> () async throws -> ApiResult
//    ) {
//        let handlerMiddleware = makeMiddleware(for: path, wrapping: handler)
//        let handler = makeHandler(
//            through: middleware,
//            to: handlerMiddleware,
//            authorize: authorization ?? self.authorization)
//        registerRoute(path: path, methods: methods, handler: handler)
//    }
//
//    @inlinable
//    public func route<Result: Encodable>(
//        path: String,
//        methods: MethodSet,
//        authorization: Authorization?,
//        middleware: [Middleware.Type] = [],
//        handler: @Sendable @escaping (T) -> @Sendable () async throws -> Result
//    ) {
//        let handlerMiddleware = makeMiddleware(for: path, wrapping: handler)
//        let authorization = authorization ?? self.authorization
//        let handler = makeHandler(
//            through: middleware,
//            to: handlerMiddleware,
//            authorize: authorization)
//        registerRoute(path: path, methods: methods, handler: handler)
//    }
//
//    @inlinable
//    public func route(
//        path: String,
//        methods: MethodSet,
//        authorization: Authorization?,
//        middleware: [Middleware.Type] = [],
//        handler: @Sendable @escaping (T) -> @Sendable () async throws -> Void
//    ) {
//        let handlerMiddleware = makeMiddleware(for: path, wrapping: handler)
//        let authorization = authorization ?? self.authorization
//        let handler = makeHandler(
//            through: middleware,
//            to: handlerMiddleware,
//            authorize: authorization)
//        registerRoute(path: path, methods: methods, handler: handler)
//    }
//
//    @inlinable
//    public func route<Model: Decodable & Sendable>(
//        path: String,
//        methods: MethodSet,
//        authorization: Authorization?,
//        middleware: [Middleware.Type] = [],
//        handler: @Sendable @escaping (T) -> (Model) async throws -> ApiResult
//    ) {
//        let handlerMiddleware = makeMiddleware(for: path, wrapping: handler)
//        let authorization = authorization ?? self.authorization
//        let handler = makeHandler(
//            through: middleware,
//            to: handlerMiddleware,
//            authorize: authorization)
//        registerRoute(path: path, methods: methods, handler: handler)
//    }
//
//    @inlinable
//    public func route<Model: Decodable & Sendable, Result: Encodable>(
//        path: String,
//        methods: MethodSet,
//        authorization: Authorization?,
//        middleware: [Middleware.Type] = [],
//        handler: @Sendable @escaping (T) -> (Model) async throws -> Result
//    ) {
//        let handlerMiddleware = makeMiddleware(for: path, wrapping: handler)
//        let authorization = authorization ?? self.authorization
//        let handler = makeHandler(
//            through: middleware,
//            to: handlerMiddleware,
//            authorize: authorization)
//        registerRoute(path: path, methods: methods, handler: handler)
//    }
//
//    @inlinable
//    public func route<Model: Decodable & Sendable>(
//        path: String,
//        methods: MethodSet,
//        authorization: Authorization?,
//        middleware: [Middleware.Type] = [],
//        handler: @Sendable @escaping (T) -> (Model) async throws -> Void
//    ) {
//        let handlerMiddleware = makeMiddleware(for: path, wrapping: handler)
//        let authorization = authorization ?? self.authorization
//        let handler = makeHandler(
//            through: middleware,
//            to: handlerMiddleware,
//            authorize: authorization)
//        registerRoute(path: path, methods: methods, handler: handler)
//    }
//
//    @inlinable
//    public func route<URLMatch: Decodable & Sendable, Model: Decodable & Sendable>(
//        path: String,
//        methods: MethodSet,
//        authorization: Authorization?,
//        middleware: [Middleware.Type] = [],
//        handler: @Sendable @escaping (T) -> (URLMatch, Model) async throws -> ApiResult
//    ) {
//        let handlerMiddleware = makeMiddleware(for: path, wrapping: handler)
//        let authorization = authorization ?? self.authorization
//        let handler = makeHandler(
//            through: middleware,
//            to: handlerMiddleware,
//            authorize: authorization)
//        registerRoute(path: path, methods: methods, handler: handler)
//    }
//
//    @inlinable
//    public func route<URLMatch: Decodable & Sendable, Model: Decodable & Sendable, Result: Encodable>(
//        path: String,
//        methods: MethodSet,
//        authorization: Authorization?,
//        middleware: [Middleware.Type] = [],
//        handler: @Sendable @escaping (T) -> (URLMatch, Model) async throws -> Result
//    ) {
//        let handlerMiddleware = makeMiddleware(for: path, wrapping: handler)
//        let authorization = authorization ?? self.authorization
//        let handler = makeHandler(
//            through: middleware,
//            to: handlerMiddleware,
//            authorize: authorization)
//        registerRoute(path: path, methods: methods, handler: handler)
//    }
//
//    @inlinable
//    public func route<URLMatch: Decodable & Sendable, Model: Decodable & Sendable>(
//        path: String,
//        methods: MethodSet,
//        authorization: Authorization?,
//        middleware: [Middleware.Type] = [],
//        handler: @Sendable @escaping (T) -> (URLMatch, Model) async throws -> Void
//    ) {
//        let handlerMiddleware = makeMiddleware(for: path, wrapping: handler)
//        let authorization = authorization ?? self.authorization
//        let handler = makeHandler(
//            through: middleware,
//            to: handlerMiddleware,
//            authorize: authorization)
//        registerRoute(path: path, methods: methods, handler: handler)
//    }
//}
