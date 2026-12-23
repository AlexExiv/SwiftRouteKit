import SwiftUI

@MainActor
struct RouterPresentationHost: View
{
    @ObservedObject
    var navigator: SwiftUINavigator
    let router: RouterSimple
    let layerIndex: Int
    let navigationBarStore: RouterNavigationBarStore

    @Environment( \.routerNavigationBarProvider )
    private var navigationBarProvider

    init( navigator: SwiftUINavigator, router: RouterSimple, layerIndex: Int, navigationBarStore: RouterNavigationBarStore )
    {
        self.navigator = navigator
        self.router = router
        self.layerIndex = layerIndex
        self.navigationBarStore = navigationBarStore
    }

    var body: some View
    {
        LayerContent()
            .sheet( item: DialogBinding() ) {
                RouterEntryView( entry: $0 )
            }
            .sheet( item: BottomSheetBinding() ) {
                RouterEntryView( entry: $0 )
                    .presentationDetents( Detents( for: $0 ) )
            }
            .RouterFullScreenCover( item: FullScreenBinding() ) { _ in
                RouterPresentationHost(
                    navigator: navigator,
                    router: router,
                    layerIndex: layerIndex + 1,
                    navigationBarStore: navigationBarStore )
            }
            .environment( \.routerNavigationBarStore, navigationBarStore )
    }

    @ViewBuilder
    private func LayerContent() -> some View
    {
        if let layer = navigator.NavigationLayer( at: layerIndex )
        {
            if layer.entries.first?.containerStyle == .tabs
            {
                TabsContent( layer: layer )
            }
            else
            {
                NavigationContent( layer: layer )
            }
        }
        else
        {
            Color.clear
        }
    }

    private func NavigationContent( layer: RouterNavigationLayer ) -> some View
    {
        NavigationStack( path: RouterLayerStackBinding( navigator: navigator, router: router, layerIndex: layerIndex ) )
        {
            NavigationLayerContent( layer: layer )
                .navigationDestination( for: RouteEntry.self ) {
                    NavigationEntryContent( $0, canGoBack: true )
                }
        }
    }

    @ViewBuilder
    private func NavigationLayerContent( layer: RouterNavigationLayer ) -> some View
    {
        if let root = layer.entries.first
        {
            NavigationEntryContent( root, canGoBack: layerIndex > 0 || layer.entries.count > 1 )
        }
        else
        {
            Color.clear
        }
    }

    private func TabsContent( layer: RouterNavigationLayer ) -> some View
    {
        ZStack
        {
            if let root = layer.entries.first
            {
                RouterEntryView( entry: root )
            }
            else
            {
                Color.clear
            }

            NavigationStack( path: RouterLayerStackBinding( navigator: navigator, router: router, layerIndex: layerIndex ) )
            {
                Color.clear
                    .navigationDestination( for: RouteEntry.self ) {
                        NavigationEntryContent( $0, canGoBack: true )
                    }
            }
            .opacity( layer.entries.count > 1 ? 1 : 0 )
            .allowsHitTesting( layer.entries.count > 1 )
        }
    }

    private func NavigationEntryContent( _ entry: RouteEntry, canGoBack: Bool ) -> some View
    {
        RouterNavigationBarEntryHost(
            store: navigationBarStore,
            provider: navigationBarProvider,
            entry: entry,
            canGoBack: canGoBack,
            back: { _ = router.Back() } ) {
                RouterEntryView( entry: entry )
            }
            .environment( \.routerNavigationBarStore, navigationBarStore )
    }

    private func Detents( for entry: RouteEntry ) -> Set<PresentationDetent>
    {
        guard case .bottomSheet( let detents ) = entry.presentationStyle else { return [.medium, .large] }

        return detents
    }

    private func DialogBinding() -> Binding<RouteEntry?>
    {
        Binding(
            get: { navigator.Dialog( for: layerIndex ) },
            set: {
                if $0 == nil, navigator.Dialog( for: layerIndex ) != nil
                {
                    router.Back()
                }
            } )
    }

    private func BottomSheetBinding() -> Binding<RouteEntry?>
    {
        Binding(
            get: { navigator.BottomSheet( for: layerIndex ) },
            set: {
                if $0 == nil, navigator.BottomSheet( for: layerIndex ) != nil
                {
                    router.Back()
                }
            } )
    }

    private func FullScreenBinding() -> Binding<RouteEntry?>
    {
        Binding(
            get: { navigator.FullScreen( after: layerIndex ) },
            set: {
                if $0 == nil, navigator.FullScreen( after: layerIndex ) != nil
                {
                    router.Back()
                }
            } )
    }
}

private extension View
{
    @ViewBuilder
    func RouterFullScreenCover<Content: View>( item: Binding<RouteEntry?>, @ViewBuilder content: @escaping ( RouteEntry ) -> Content ) -> some View
    {
        #if os(iOS)
        fullScreenCover( item: item ) {
            content( $0 )
        }
        #else
        sheet( item: item ) {
            content( $0 )
        }
        #endif
    }
}

@MainActor
private func RouterLayerStackBinding( navigator: SwiftUINavigator, router: RouterSimple, layerIndex: Int ) -> Binding<[RouteEntry]>
{
    Binding(
        get: {
            Array( (navigator.NavigationLayer( at: layerIndex )?.entries ?? []).dropFirst() )
        },
        set: {
            let currentEntries = navigator.NavigationLayer( at: layerIndex )?.entries ?? []
            let currentStackCount = max( 0, currentEntries.count - 1 )
            let removedCount = currentStackCount - $0.count

            if removedCount <= 0
            {
                navigator.SetLayerStack( $0, at: layerIndex )
            }
            else
            {
                for _ in 0..<removedCount
                {
                    router.Back()
                }
            }
        } )
}
