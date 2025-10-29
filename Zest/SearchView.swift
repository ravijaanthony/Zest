//
//  SearchView.swift
//  Zest
//
//  Created by Development Laptop on 2025-10-29.
//

import SwiftUI

struct SearchView: View {
    
    @State private var searchText: String = ""
    
    private var searchResults: [RecipeSummary] {
        if searchText.isEmpty {
            return mockDataStorage.summaries
        } else {
            return mockDataStorage.summaries.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            List(searchResults) { recipe in
                NavigationLink(value: recipe.id) {
                    RecipeCardView(recipe: recipe)
                }
                .padding(.vertical, 4)
            }
            .listStyle(.plain)
            .navigationTitle("Zest")
            .searchable(text: $searchText,
                        prompt: "Search by ingredient (e.g. chicken)")
            
            .navigationDestination(for: String.self) { recipeID in
                if let recipeDetail = mockDataStorage.fetchDetail(for: recipeID) {
                    RecipeDetailView(recipe: recipeDetail)
                }
            }
        }
    }
}

#Preview {
    SearchView()
}
