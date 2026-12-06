public protocol Middleware {
    static func chain(
        with middleware: @Sendable @escaping (Context) async throws -> Void
    ) -> @Sendable (Context) async throws -> Void
}
