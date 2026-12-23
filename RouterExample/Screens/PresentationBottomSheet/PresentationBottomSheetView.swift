import SwiftUI
import RouterSwiftUI

struct PresentationBottomSheetView<ViewModel: PresentationBottomSheetViewModel>: RouterBottomSheetView
{
    static var routerPresentationDetents: Set<PresentationDetent>
    {
        [.medium, .large]
    }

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
            Text( "Bottom sheet" )
                .font( .title2 )

            Text( "Этот экран открыт через presentationDetents." )
                .multilineTextAlignment( .center )
                .foregroundStyle( .secondary )

            Button( "Закрыть" )
            {
                viewModel.OnClose()
            }
            .buttonStyle( .borderedProminent )
        }
        .frame( maxWidth: .infinity )
        .padding( 24 )
    }
}

#Preview
{
    PresentationBottomSheetView( viewModel: PresentationBottomSheetViewModelStub() )
}
