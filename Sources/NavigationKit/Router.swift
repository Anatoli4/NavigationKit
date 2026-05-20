import SwiftUI

@MainActor
open class Router: ObservableObject {
    @Published
    public internal(set) var stack: [AnyRoutable] = []

    @Published
    public private(set) var rootView: AnyView?

    public init(root: any Routable) {
        rootView = AnyRoutable(root).makeView()
    }

    public func setRoot(_ route: any Routable) {
        rootView = AnyRoutable(route).makeView()
    }

    func trimStack(to count: Int) {
        while stack.count > count {
            stack.removeLast()
        }
    }
}

extension Router: Navigable {
    public func route(to route: any Routable) {
        stack.append(AnyRoutable(route))
    }

    public func replaceRoot(with route: any Routable) {
        stack.removeAll()
        setRoot(route)
    }

    public func routeBack() {
        guard !stack.isEmpty else { return }
        stack.removeLast()
    }

    public func routeToRoot() {
        stack.removeAll()
    }
}
