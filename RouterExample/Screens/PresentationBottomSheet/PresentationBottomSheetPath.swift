import RouterSwiftUI

struct PresentationBottomSheetPath: RoutePath, EmptyParamsPath
{
    init()
    {
    }
}

@Route( uri: "/presentation/bottom-sheet" )
final class PresentationBottomSheetRouteController: RouteControllerVM<PresentationBottomSheetPath, PresentationBottomSheetViewModelImpl, PresentationBottomSheetView<PresentationBottomSheetViewModelImpl>>
{
    override func OnCreateViewModel( path: PresentationBottomSheetPath ) -> PresentationBottomSheetViewModelImpl
    {
        PresentationBottomSheetViewModelImpl()
    }
}
