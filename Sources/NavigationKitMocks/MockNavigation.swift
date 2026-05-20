import NavigationKit

@MainActor
public final class MockNavigation: Navigable {
    public init() {}

    public func route(to route: any Routable) {}

    public func replaceRoot(with route: any Routable) {}

    public func replace(with route: any Routable) {}

    public func routeBack() {}

    public func routeToRoot() {}
}
