import Combine
import RouterSwiftUI

@MainActor
protocol PresentationPushViewModel: ObservableObject
{
    func OnClose()
}

@MainActor
final class PresentationPushViewModelStub: PresentationPushViewModel
{
    func OnClose()
    {
    }
}

@MainActor
final class PresentationPushViewModelImpl: RouterViewModel, PresentationPushViewModel
{
    func OnClose()
    {
        router.Back()
    }
}
