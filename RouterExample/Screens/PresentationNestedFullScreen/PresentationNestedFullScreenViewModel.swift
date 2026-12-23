import Combine
import RouterSwiftUI

@MainActor
protocol PresentationNestedFullScreenViewModel: ObservableObject
{
    func OnClose()
}

@MainActor
final class PresentationNestedFullScreenViewModelStub: PresentationNestedFullScreenViewModel
{
    func OnClose()
    {
    }
}

@MainActor
final class PresentationNestedFullScreenViewModelImpl: RouterViewModel, PresentationNestedFullScreenViewModel
{
    func OnClose()
    {
        router.Back()
    }
}
