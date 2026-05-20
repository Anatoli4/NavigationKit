import SwiftUI

public typealias Routable = ViewFactory & Hashable

public protocol ViewFactory {
    @MainActor
    func makeView() -> AnyView
}

public protocol Navigable: AnyObject {
    @MainActor
    func route(to route: any Routable)

    @MainActor
    func replaceRoot(with route: any Routable)

    @MainActor
    func routeBack()

    @MainActor
    func routeToRoot()
}
