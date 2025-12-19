
import SwiftUI

struct LoadingView: View {
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()
            
            ProgressView()
                .controlSize(.large)
                .tint(Color("brandPrimary"))
        }
    }
}

#Preview {
    LoadingView()
}
