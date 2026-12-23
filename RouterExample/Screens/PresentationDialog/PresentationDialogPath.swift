import RouterSwiftUI

struct PresentationDialogPath: RoutePath, EmptyParamsPath
{
    init()
    {
    }
}

@Route( uri: "/presentation/dialog" )
final class PresentationDialogRouteController: RouteControllerVM<PresentationDialogPath, PresentationDialogViewModelImpl, PresentationDialogView<PresentationDialogViewModelImpl>>
{
    override func OnCreateViewModel( path: PresentationDialogPath ) -> PresentationDialogViewModelImpl
    {
        PresentationDialogViewModelImpl()
    }
}
