import SwiftUI

struct LegacyNavigationHost: View {
    @ObservedObject
    var router: Router

    var body: some View {
        NavigationView {
            ZStack {
                router.rootView
                LegacyStackLinks(stack: $router.stack)
            }
        }
        .navigationViewStyle(.stack)
    }
}

private struct LegacyStackLinks: View {
    @Binding
    var stack: [AnyRoutable]

    var body: some View {
        if !stack.isEmpty {
            NavigationLink(
                destination: LegacyStackDestination(stack: $stack, index: 0),
                isActive: Binding(
                    get: { !stack.isEmpty },
                    set: { isActive in
                        if !isActive {
                            stack.removeAll()
                        }
                    }
                ),
                label: { EmptyView() }
            )
            .hidden()
        }
    }
}

private struct LegacyStackDestination: View {
    @Binding
    var stack: [AnyRoutable]

    let index: Int

    var body: some View {
        stack[index].makeView()
            .background(
                Group {
                    if index + 1 < stack.count {
                        NavigationLink(
                            destination: LegacyStackDestination(stack: $stack, index: index + 1),
                            isActive: Binding(
                                get: { stack.count > index + 1 },
                                set: { isActive in
                                    guard !isActive, stack.count > index + 1 else { return }
                                    stack.removeLast(stack.count - index - 1)
                                }
                            ),
                            label: { EmptyView() }
                        )
                        .hidden()
                    }
                }
            )
    }
}
