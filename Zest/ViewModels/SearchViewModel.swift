import Foundation
import Combine

@MainActor
class SearchViewModel: ObservableObject {
    
    @Published var recipes: [MainIngredient] = []
    @Published var searchTerm: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    private let networkingService = NetworkingService()

    func search() async {
        
        guard !searchTerm.isEmpty else {
            recipes = []
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            let fetchedRecipes = try await networkingService.fetchRecipes(ingredient: searchTerm)
            
            if fetchedRecipes.isEmpty {
                self.recipes = []
                self.errorMessage = "No recipes found for '\(searchTerm)'."
            } else {
                self.recipes = fetchedRecipes
            }
            
        } catch {
            self.recipes = []
            self.errorMessage = "Failed to fetch recipes. Please try again."
            print("Error: \(error.localizedDescription)")
        }
        
        self.isLoading = false
    }
}
