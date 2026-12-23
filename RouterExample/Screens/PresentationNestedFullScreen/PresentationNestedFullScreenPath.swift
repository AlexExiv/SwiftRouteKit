import RouterSwiftUI

struct PresentationNestedFullScreenPath: RoutePath, EmptyParamsPath
{
    init()
    {
    }
}

@Route( uri: "/presentation/full-screen/nested" )
final class PresentationNestedFullScreenRouteController: RouteControllerVM<PresentationNestedFullScreenPath, PresentationNestedFullScreenViewModelImpl, PresentationNestedFullScreenView<PresentationNestedFullScreenViewModelImpl>>
{
    override func OnCreateViewModel( path: PresentationNestedFullScreenPath ) -> PresentationNestedFullScreenViewModelImpl
    {
        PresentationNestedFullScreenViewModelImpl()
    }
}
