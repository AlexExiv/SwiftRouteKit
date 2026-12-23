import SwiftUI

public struct RouterHost<RootPath: RoutePath>: View
{
    @StateObject
    private var navigator = SwiftUINavigator()

    @StateObject
    private var navigationBarStore = RouterNavigationBarStore()

    private let router: RouterSimple
    private let rootPath: RootPath?

    public init( router: RouterSimple, rootPath: RootPath? = nil )
    {
        self.router = router
        self.rootPath = rootPath
    }

    public var body: some View
    {
        RouterPresentationHost(
            navigator: navigator,
            router: router,
            layerIndex: 0,
            navigationBarStore: navigationBarStore )
            .environment( \.router, router )
            .environment( \.routerNavigationBarStore, navigationBarStore )
            .onAppear {
                router.BindExecutor( SwiftUICommandExecutor( navigator: navigator ) )
                if let rootPath, router.isEmpty
                {
                    router.Route( rootPath )
                }
            }
            .onDisappear {
                router.UnbindExecutor()
            }
            .onChange( of: navigator.visibleEntryIDs ) {
                router.SyncVisibleEntries( $0 )
            }
    }

}

public struct RouterEntryView: View
{
    @Environment( \.routerContentBottomInset )
    private var routerContentBottomInset

    public let entry: RouteEntry

    public init( entry: RouteEntry )
    {
        self.entry = entry
    }

    @ViewBuilder
    public var body: some View
    {
        if let router = entry.router
        {
            Content()
                .environment( \.router, router )
        }
        else
        {
            Content()
        }
    }

    private func Content() -> some View
    {
        Group {
            if let view = try? entry.controller.MakeView( entry: entry )
            {
                view
            }
            else
            {
                EmptyView()
            }
        }
        .environment( \.routeEntry, entry )
        .modifier( RouterContentBottomInsetModifier( contentBottomInset: ContentBottomInset() ) )
    }

    private func ContentBottomInset() -> CGFloat
    {
        if entry.isPush
        {
            return routerContentBottomInset
        }

        return 0
    }
}

private struct RouterContentBottomInsetModifier: ViewModifier
{
    let contentBottomInset: CGFloat

    @ViewBuilder
    func body( content: Content ) -> some View
    {
        if contentBottomInset > 0
        {
            content
                .safeAreaInset( edge: .bottom )
                {
                    Color.clear.frame( height: contentBottomInset )
                }
        }
        else
        {
            content
        }
    }
}

public struct AnyRouterHost: View
{
    private let router: RouterSimple
    private let rootPath: AnyRoutePath?

    public init( router: RouterSimple, rootPath: AnyRoutePath? = nil )
    {
        self.router = router
        self.rootPath = rootPath
    }

    public var body: some View
    {
        _AnyRouterHost( router: router, rootPath: rootPath )
    }
}

private struct _AnyRouterHost: View
{
    @StateObject
    private var navigator = SwiftUINavigator()

    @StateObject
    private var navigationBarStore = RouterNavigationBarStore()

    let router: RouterSimple
    let rootPath: AnyRoutePath?

    var body: some View
    {
        RouterPresentationHost(
            navigator: navigator,
            router: router,
            layerIndex: 0,
            navigationBarStore: navigationBarStore )
            .environment( \.router, router )
            .environment( \.routerNavigationBarStore, navigationBarStore )
            .onAppear {
                router.BindExecutor( SwiftUICommandExecutor( navigator: navigator ) )
                if let rootPath, router.isEmpty
                {
                    router.Route( RouteParams( path: rootPath ) )
                }
            }
            .onDisappear {
                router.UnbindExecutor()
            }
            .onChange( of: navigator.visibleEntryIDs ) {
                router.SyncVisibleEntries( $0 )
            }
    }

}
