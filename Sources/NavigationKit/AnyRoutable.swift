import SwiftUI

public struct AnyRoutable: Routable {
    private let base: any Routable
    private let equals: (any Routable) -> Bool

    public init<T: Routable>(_ routable: T) {
        base = routable
        equals = { other in
            guard let otherBase = other as? T else { return false }
            return routable == otherBase
        }
    }

    @MainActor
    public func makeView() -> AnyView {
        base.makeView()
    }

    public func hash(into hasher: inout Hasher) {
        base.hash(into: &hasher)
    }

    public static func == (lhs: AnyRoutable, rhs: AnyRoutable) -> Bool {
        lhs.equals(rhs.base)
    }
}
