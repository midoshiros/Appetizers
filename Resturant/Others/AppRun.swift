
import SwiftUI

@main
struct ResturantApp: App {
    
    @State var order = Order()
    
    var body: some Scene {
        WindowGroup {
            ApptizerTabView().environment(order)
        }
    }
}
