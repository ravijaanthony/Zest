import SwiftUI

struct SearchView: View {
    
    @StateObject private var viewModel = SearchViewModel()
    
    var body: some View {
        NavigationStack {
            List(viewModel.recipes) { meal in
                NavigationLink(value: meal) {
                    RecipeCardView(mainIngredient: meal)
                }
            }
            .overlay {
                if viewModel.recipes.isEmpty {
                    
                    if viewModel.isLoading {
                        ProgressView()
                    }
                    else if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .padding()
                    }
                    else {
                        Text("Try searching for an ingredient like 'chicken' to find recipes.")
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .padding()
                    }
                }
            }
            .navigationTitle("Zest")
            .navigationDestination(for: MainIngredient.self) { meal in
                RecipeDetailView(mealID: meal.finalMealID)
            }
        }
        .searchable(text: $viewModel.searchTerm, prompt: "Search by ingredient (e.g. chicken)")
        .onSubmit(of: .search) {
            Task {
                await viewModel.search()
            }
        }
    }
}

#Preview {
    SearchView()
}
