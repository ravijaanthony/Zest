//
//  RecipeDetailView.swift
//  Zest
//
//  Created by Development Laptop on 2025-10-30.
//

import SwiftUI

struct RecipeDetailView: View {
    
    let recipe: RecipeDetail
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                
                AsyncImage(url: URL(string: recipe.imageURL)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                } placeholder: {
                    Rectangle()
                        .aspectRatio(1, contentMode: .fit)
                        .foregroundColor(.gray.opacity(0.3))
                }
                
                VStack(alignment: .leading, spacing: 24) {
                    
                    Text(recipe.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Ingredients")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        ForEach(recipe.ingredients, id: \.self) { ingredient in
                            Text("• \(ingredient)")
                                .font(.body)
                        }
                    }
                    
                    Divider()
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Instructions")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text(recipe.instructions)
                            .font(.body)
                            .lineSpacing(10)
                            .multilineTextAlignment(.leading)
                    }
                }
                .padding()
            }
        }
        .navigationTitle(recipe.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    
                } label: {
                    Image(systemName: "heart")
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        RecipeDetailView(recipe: mockDataStorage.details[0])
    }
}
