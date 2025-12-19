import SwiftUI

struct Meal: View {
    let meal: Appetizer
    
    var body: some View {
        HStack {
            CachedAsyncImage(url: meal.imageURL) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 120, height: 90)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .clipped()
            } placeholder: {
                LoadingView()
                    .frame(width: 120, height: 90)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .clipped()
            }
            
            VStack(alignment: .leading, spacing: 5) {
                Text(meal.name)
                    .font(.title2)
                    .fontWeight(.medium)
                
                Text(meal.price, format: .currency(code: "USD"))
                    .foregroundStyle(.secondary)
                    .fontWeight(.semibold)
            }
            .padding(.leading)
        }
    }
}

/*
 AsyncImage(url: URL(string: meal.imageURL)) { phase in
     if let image = phase.image {
         image
             .resizable()
             .aspectRatio(contentMode: .fill)
     } else {
         LoadingView()
     }
 }
 .frame(width: 120, height: 90)
 .clipShape(RoundedRectangle(cornerRadius: 8))
 
 */
