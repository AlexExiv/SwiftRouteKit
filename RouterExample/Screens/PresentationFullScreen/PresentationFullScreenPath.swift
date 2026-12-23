import RouterSwiftUI

struct PresentationFullScreenPath: RoutePath, EmptyParamsPath
{
    init()
    {
    }
}

@Route( uri: "/presentation/full-screen" )
final class PresentationFullScreenRouteController: RouteControllerVM<PresentationFullScreenPath, PresentationFullScreenViewModelImpl, PresentationFullScreenView<PresentationFullScreenViewModelImpl>>
{
    override func OnCreateViewModel( path: PresentationFullScreenPath ) -> PresentationFullScreenViewModelImpl
    {
        PresentationFullScreenViewModelImpl()
    }
}
