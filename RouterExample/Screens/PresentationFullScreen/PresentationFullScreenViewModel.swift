import Combine
import RouterSwiftUI

@MainActor
protocol PresentationFullScreenViewModel: ObservableObject
{
    func OnShowDialog()
    func OnShowBottomSheet()
    func OnShowPush()
    func OnShowNestedFullScreen()
}

@MainActor
final class PresentationFullScreenViewModelStub: PresentationFullScreenViewModel
{
    func OnShowDialog()
    {
    }

    func OnShowBottomSheet()
    {
    }

    func OnShowPush()
    {
    }

    func OnShowNestedFullScreen()
    {
    }
}

@MainActor
final class PresentationFullScreenViewModelImpl: RouterViewModel, PresentationFullScreenViewModel
{
    func OnShowDialog()
    {
        router.Route( PresentationDialogPath() )
    }

    func OnShowBottomSheet()
    {
        router.Route( PresentationBottomSheetPath() )
    }

    func OnShowPush()
    {
        router.Route( PresentationPushPath() )
    }

    func OnShowNestedFullScreen()
    {
        router.Route( PresentationNestedFullScreenPath() )
    }
}
