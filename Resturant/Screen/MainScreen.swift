import SwiftUI

struct ApptizerTabView: View {
//    @Environment(Order.self) var order
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                MealList()
            }
            
            
            Tab("Order", systemImage: "bag") {
                OrderView()
//                    .badge(order.itms.count)
            }
            
            Tab("Account", systemImage: "person") {
                AccountView()
            }
        }
        .tint(Color("brandPrimary"))
    }
}

#Preview {
    ApptizerTabView()
}
