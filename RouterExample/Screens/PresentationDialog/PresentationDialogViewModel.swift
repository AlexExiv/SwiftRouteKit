import Combine
import RouterSwiftUI

@MainActor
protocol PresentationDialogViewModel: ObservableObject
{
    func OnClose()
}

@MainActor
final class PresentationDialogViewModelStub: PresentationDialogViewModel
{
    func OnClose()
    {
    }
}

@MainActor
final class PresentationDialogViewModelImpl: RouterViewModel, PresentationDialogViewModel
{
    func OnClose()
    {
        router.Back()
    }
}
