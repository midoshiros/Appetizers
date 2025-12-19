import SwiftUI

struct mealDetailView: View {
    @Environment(Order.self) var order
    
    let meal: Appetizer
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack {

            CachedAsyncImage(url: meal.imageURL) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 320, height: 200)
                    .cornerRadius(8)
                    .clipped()
            } placeholder: {
                Image("DyDBHoZg")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 320, height: 200)
                    .cornerRadius(8)
                    .clipped()
            }
            
            VStack {
                Text(meal.name)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text(meal.description)
                    .multilineTextAlignment(.center)
                    .font(.body)
                    .padding()
            }
            
            Spacer()
            
            HStack(spacing: 40) {
                VStack(spacing: 5) {
                    Text("Calories")
                        .font(.caption)
                        .fontWeight(.bold)
                    
                    Text("\(meal.calories)")
                        .foregroundColor(.secondary)
                        .fontWeight(.semibold)
                        .italic()
                }
                
                VStack(spacing: 5) {
                    Text("Carbs")
                        .font(.caption)
                        .fontWeight(.bold)
                    
                    Text("\(meal.carbs)")
                        .foregroundColor(.secondary)
                        .fontWeight(.semibold)
                        .italic()
                }
                
                VStack(spacing: 5) {
                    Text("Protein")
                        .font(.caption)
                        .fontWeight(.bold)
                    
                    Text("\(meal.protein)")
                        .foregroundColor(.secondary)
                        .fontWeight(.semibold)
                        .italic()
                }
            }
            
            Spacer()
            
            Button {
                order.add(meal)
                isPresented = false
            } label: {
                Text(" $ \(meal.price, specifier: "%.2f") - Add to Order")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .frame(width: 260, height: 50)
                    .foregroundColor(.white)
                    .background(Color("brandPrimary"))
                    .cornerRadius(10)
            }
            .padding(.bottom, 30)
        }
        .frame(width: 320, height: 525)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 40)
        .overlay(
            Button {
                isPresented = false
            } label: {
                ZStack {
                    Circle()
                        .frame(width: 30, height: 30)
                        .foregroundColor(.white)
                        .opacity(0.6)
                    
                    Image(systemName: "xmark")
                        .imageScale(.medium)
                        .frame(width: 40, height: 40)
                        .foregroundColor(.black)
                }
            }, alignment: .topTrailing
        )
    }
}
