//
//  RecipeCardView.swift
//  Zest
//
//  Created by Development Laptop on 2025-10-29.
//

import SwiftUI

struct RecipeCardView: View {
    
    let recipe: RecipeSummary
    
    var body: some View {
        HStack(spacing: 16) {
            AsyncImage(url: URL(string: recipe.thumbnailURL)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 80, height: 80)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            } placeholder: {
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: 80, height: 80)
                    .foregroundColor(.gray.opacity(0.3))
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(recipe.name)
                    .font(.headline)
                    .lineLimit(2)
                
                Text("Category: \(recipe.category)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.callout.weight(.light))
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    List(mockDataStorage.summaries) { recipe in
        RecipeCardView(recipe: recipe)
    }
    .listStyle(.plain)
}
