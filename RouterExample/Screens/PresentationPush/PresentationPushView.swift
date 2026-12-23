import SwiftUI
import RouterSwiftUI

struct PresentationPushView<ViewModel: PresentationPushViewModel>: RouterView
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
            Image( systemName: "arrow.right" )
                .font( .largeTitle )

            Text( "Push screen" )
                .font( .title2 )

            Text( "Этот экран находится внутри full screen NavigationStack." )
                .multilineTextAlignment( .center )
                .foregroundStyle( .secondary )

            Button( "Закрыть push-экран" )
            {
                viewModel.OnClose()
            }
            .buttonStyle( .borderedProminent )
        }
        .padding( 24 )
        .frame( maxWidth: .infinity, maxHeight: .infinity )
        .navigationTitle( "Push" )
        .topAppBarTitle( "Push" )
    }
}

#Preview
{
    PresentationPushView( viewModel: PresentationPushViewModelStub() )
}
