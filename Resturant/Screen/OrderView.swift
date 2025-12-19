
import SwiftUI

struct OrderView: View {
    @Environment(Order.self) var order
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack {
                    List {
                        ForEach(order.itms) { item in
                            Meal(meal: item)
                        }
                        .onDelete { index in
                            order.itms.remove(atOffsets: index)
                        }
                    }
                    .listStyle(.plain)
                    
                    Button {
                        
                    } label: {
                        Text(" $\(order.totalPrice, specifier:"%.2f") Place order")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .frame(width: 260, height: 50)
                            .foregroundColor(.white)
                            .background(Color("brandPrimary"))
                            .cornerRadius(10)
                    }
                    .padding(25)
                }
                
                if order.itms.isEmpty {
                    emptyState(
                        imageName: "empty-order",
                        message: "you don't have any orders.\n please add an appetizer"
                    )
                }
            }
            .navigationTitle("🧾 Orders")   // ← FIXED
        }
    }
}
#Preview {
    OrderView()
        
}


