import SwiftUI

@available(iOS 16.0, *)
struct ModernNavigationHost: View {
    @ObservedObject
    var router: Router

    @State
    private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            router.rootView
                .navigationDestination(for: AnyRoutable.self) { route in
                    route.makeView()
                }
        }
        .onAppear {
            syncPathFromStack()
        }
        .onChange(of: router.stack.count) { _ in
            syncPathFromStack()
        }
        .onChange(of: path.count) { count in
            router.trimStack(to: count)
        }
    }

    private func syncPathFromStack() {
        var updated = NavigationPath()
        for route in router.stack {
            updated.append(route)
        }
        path = updated
    }
}
