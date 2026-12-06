public protocol AuthorizationProtocol: Sendable {
    func authenticate(context: Context) throws
    func loginRequired(context: Context)
    func accessDenied(context: Context)
}
