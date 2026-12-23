import SwiftUI
import RouterSwiftUI

struct PresentationNestedFullScreenView<ViewModel: PresentationNestedFullScreenViewModel>: RouterFullScreenView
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
            Image( systemName: "rectangle.on.rectangle" )
                .font( .largeTitle )

            Text( "Second full screen" )
                .font( .title2 )

            Text( "Первый full screen остаётся под этим экраном." )
                .multilineTextAlignment( .center )
                .foregroundStyle( .secondary )

            Button( "Закрыть full screen" )
            {
                viewModel.OnClose()
            }
            .buttonStyle( .borderedProminent )
        }
        .padding( 24 )
        .frame( maxWidth: .infinity, maxHeight: .infinity )
        .navigationTitle( "Second full screen" )
        .topAppBarTitle( "Second full screen" )
    }
}

#Preview
{
    PresentationNestedFullScreenView( viewModel: PresentationNestedFullScreenViewModelStub() )
}
