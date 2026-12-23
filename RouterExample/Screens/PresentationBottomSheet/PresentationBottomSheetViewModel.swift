import Combine
import RouterSwiftUI

@MainActor
protocol PresentationBottomSheetViewModel: ObservableObject
{
    func OnClose()
}

@MainActor
final class PresentationBottomSheetViewModelStub: PresentationBottomSheetViewModel
{
    func OnClose()
    {
    }
}

@MainActor
final class PresentationBottomSheetViewModelImpl: RouterViewModel, PresentationBottomSheetViewModel
{
    func OnClose()
    {
        router.Back()
    }
}
