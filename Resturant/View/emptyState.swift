//
//  emptyState.swift
//  Resturant
//
//  Created by Ahmad Hamdy on 13/11/2025.
//

import SwiftUI

struct emptyState: View {
    
    let imageName: String
    let message: String
    
    var body: some View {
        ZStack{
            Color(.systemBackground)
                .ignoresSafeArea()
            VStack{
                Image(imageName) //  "empty-order"
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 150)
                    
                Text(message)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                    .padding()
                    
            }
        }
        .offset(y:-70)
    }
}
