import SwiftUI
import RouterSwiftUI

struct PresentationDialogView<ViewModel: PresentationDialogViewModel>: RouterDialogView
{
    @ObservedObject
    var viewModel: ViewModel

    init( viewModel: ViewModel )
    {
        self.viewModel = viewModel
    }

    var body: some View
    {
        VStack( spacing: 16 )
        {
            Text( "Dialog" )
                .font( .title2 )

            Text( "Этот экран открыт поверх full screen слоя." )
                .multilineTextAlignment( .center )
                .foregroundStyle( .secondary )

            Button( "Закрыть" )
            {
                viewModel.OnClose()
            }
            .buttonStyle( .borderedProminent )
        }
        .padding( 24 )
    }
}

#Preview
{
    PresentationDialogView( viewModel: PresentationDialogViewModelStub() )
}
