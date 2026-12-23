import SwiftUI
import RouterSwiftUI

struct PresentationFullScreenView<ViewModel: PresentationFullScreenViewModel>: RouterFullScreenView
{
    @ObservedObject
    var viewModel: ViewModel

    init( viewModel: ViewModel )
    {
        self.viewModel = viewModel
    }

    var body: some View
    {
        List
        {
            Section
            {
                Button
                {
                    viewModel.OnShowDialog()
                } label:
                {
                    Label( "Открыть диалог", systemImage: "rectangle.center.inset.filled" )
                }

                Button
                {
                    viewModel.OnShowBottomSheet()
                } label:
                {
                    Label( "Открыть bottom sheet", systemImage: "rectangle.bottomhalf.inset.filled" )
                }

                Button
                {
                    viewModel.OnShowPush()
                } label:
                {
                    Label( "Открыть push-экран", systemImage: "arrow.right" )
                }

                Button
                {
                    viewModel.OnShowNestedFullScreen()
                } label:
                {
                    Label( "Открыть ещё один full screen", systemImage: "rectangle.on.rectangle" )
                }
            } header:
            {
                Text( "Presentation" )
            }
        }
        .navigationTitle( "Full screen" )
        .topAppBarTitle( "Full screen" )
    }
}

#Preview
{
    PresentationFullScreenView( viewModel: PresentationFullScreenViewModelStub() )
}
