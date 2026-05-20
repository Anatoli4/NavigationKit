import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

public struct NavigationHost: View {
    @ObservedObject
    private var router: Router

    private let preferredColorScheme: ColorScheme?
    private let navigationBarColorScheme: ColorScheme?
    private let hidesTabBar: Bool

    public init(
        router: Router,
        preferredColorScheme: ColorScheme? = nil,
        navigationBarColorScheme: ColorScheme? = nil,
        hidesTabBar: Bool = false
    ) {
        _router = ObservedObject(wrappedValue: router)
        self.preferredColorScheme = preferredColorScheme
        self.navigationBarColorScheme = navigationBarColorScheme
        self.hidesTabBar = hidesTabBar

        #if canImport(UIKit)
        if hidesTabBar {
            UITabBar.appearance().isHidden = true
        }
        #endif
    }

    public var body: some View {
        Group {
            if #available(iOS 16.0, *) {
                ModernNavigationHost(router: router)
            } else {
                LegacyNavigationHost(router: router)
            }
        }
        .modifier(PreferredColorSchemeModifier(scheme: preferredColorScheme))
        .modifier(NavigationBarColorSchemeModifier(scheme: navigationBarColorScheme))
    }
}

private struct PreferredColorSchemeModifier: ViewModifier {
    let scheme: ColorScheme?

    func body(content: Content) -> some View {
        if let scheme {
            content.preferredColorScheme(scheme)
        } else {
            content
        }
    }
}

private struct NavigationBarColorSchemeModifier: ViewModifier {
    let scheme: ColorScheme?

    func body(content: Content) -> some View {
        #if os(iOS)
        if let scheme {
            if #available(iOS 16.0, *) {
                content.toolbarColorScheme(scheme, for: .navigationBar)
            } else {
                content.onAppear {
                    applyNavigationBarAppearance(scheme)
                }
            }
        } else {
            content
        }
        #else
        content
        #endif
    }

    #if os(iOS)
    private func applyNavigationBarAppearance(_ scheme: ColorScheme) {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithDefaultBackground()
        let standard = UINavigationBar.appearance()
        standard.standardAppearance = appearance
        standard.compactAppearance = appearance
        standard.scrollEdgeAppearance = appearance
        standard.overrideUserInterfaceStyle = scheme == .dark ? .dark : .light
    }
    #endif
}
