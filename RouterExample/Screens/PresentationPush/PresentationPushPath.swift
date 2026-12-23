import RouterSwiftUI

struct PresentationPushPath: RoutePath, EmptyParamsPath
{
    init()
    {
    }
}

@Route( uri: "/presentation/push" )
final class PresentationPushRouteController: RouteControllerVM<PresentationPushPath, PresentationPushViewModelImpl, PresentationPushView<PresentationPushViewModelImpl>>
{
    override func OnCreateViewModel( path: PresentationPushPath ) -> PresentationPushViewModelImpl
    {
        PresentationPushViewModelImpl()
    }
}
