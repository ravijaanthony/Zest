import SwiftUI

struct Ingredient: Identifiable {
    let id = UUID()
    let name: String
    let measure: String?
}

struct RecipeDetailView: View {
    let mealID: String

    @State private var meal: Meal?
    @State private var isFavorite = false

    private let networkingService = NetworkingService()

    private var ingredientList: [Ingredient] {
        guard let meal = meal else { return [] }
        let pairs = [
            (meal.strIngredient1, meal.strMeasure1), (meal.strIngredient2, meal.strMeasure2),
            (meal.strIngredient3, meal.strMeasure3), (meal.strIngredient4, meal.strMeasure4),
            (meal.strIngredient5, meal.strMeasure5), (meal.strIngredient6, meal.strMeasure6),
            (meal.strIngredient7, meal.strMeasure7), (meal.strIngredient8, meal.strMeasure8),
            (meal.strIngredient9, meal.strMeasure9), (meal.strIngredient10, meal.strMeasure10),
            (meal.strIngredient11, meal.strMeasure11), (meal.strIngredient12, meal.strMeasure12),
            (meal.strIngredient13, meal.strMeasure13), (meal.strIngredient14, meal.strMeasure14),
            (meal.strIngredient15, meal.strMeasure15), (meal.strIngredient16, meal.strMeasure16),
            (meal.strIngredient17, meal.strMeasure17), (meal.strIngredient18, meal.strMeasure18),
            (meal.strIngredient19, meal.strMeasure19), (meal.strIngredient20, meal.strMeasure20)
        ]

        return pairs.compactMap { ingredient, measure in
            guard let ingredient = ingredient,
                  !ingredient.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return nil }
            return Ingredient(name: ingredient, measure: measure)
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                RecipeHeaderImage(imageURL: meal?.mealThumbnail)
                RecipeDetailContent(meal: meal, ingredientList: ingredientList)
            }
            .background(Color(.systemBackground))
        }
        .navigationTitle(meal?.mealName ?? "Recipe Detail")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                        isFavorite.toggle()
                    }
                } label: {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .font(.title3)
                        .foregroundStyle(isFavorite ? .red : .primary)
                }
            }
        }
        .task {
            do {
                meal = try await networkingService.fetchRecipeDetails(id: mealID)
            } catch {
                print("Error fetching details for meal ID \(mealID): \(error)")
            }
        }
        .ignoresSafeArea(.container, edges: .top)
    }
}

private struct RecipeHeaderImage: View {
    let imageURL: String?

    var body: some View {
        AsyncImage(url: URL(string: imageURL ?? "")) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            case .failure:
                Color.gray.opacity(0.08)
                    .overlay(
                        Image(systemName: "fork.knife.circle.fill")
                            .font(.system(size: 48))
                            .foregroundStyle(.tertiary)
                    )
            case .empty:
                Color.gray.opacity(0.08)
                    .overlay(
                        ProgressView()
                            .tint(.secondary)
                    )
            @unknown default:
                EmptyView()
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 280)
        .clipped()
    }
}

private struct RecipeDetailContent: View {
    let meal: Meal?
    let ingredientList: [Ingredient]

    var body: some View {
        VStack(alignment: .leading, spacing: 32) {
            RecipeTitleSection(meal: meal)

            Divider()
                .padding(.horizontal, -4)

            IngredientsSection(meal: meal, ingredientList: ingredientList)

            Divider()
                .padding(.horizontal, -4)

            InstructionsSection(meal: meal)
        }
        .padding(.horizontal, 20)
        .padding(.top, 32)
        .padding(.bottom, 50)
        .background(Color(.systemBackground))
        .clipShape(
            .rect(
                topLeadingRadius: 24,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: 24,
                style: .continuous
            )
        )
    }
}

private struct RecipeTitleSection: View {
    let meal: Meal?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(meal?.mealName ?? "Loading Recipe Title...")
                .font(.largeTitle)
                .fontWeight(.heavy)
                .foregroundStyle(.primary)
                .lineLimit(3)

            if let category = meal?.mealCategory, !category.isEmpty {
                Text(category)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .padding(.vertical, 7)
                    .padding(.horizontal, 16)
                    .background(
                        Capsule()
                            .fill(Color(red: 1.0, green: 0.49, blue: 0.0).opacity(0.12))
                    )
                    .foregroundColor(Color(red: 1.0, green: 0.49, blue: 0.0))
                    .accessibilityLabel("Category: \(category)")
            } else {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.gray.opacity(0.1))
                    .frame(width: 100, height: 28)
                    .redacted(reason: .placeholder)
            }
        }
        .redacted(reason: meal == nil ? .placeholder : [])
    }
}


private struct IngredientsSection: View {
    let meal: Meal?
    let ingredientList: [Ingredient]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Ingredients")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.primary)

            if meal == nil {
                HStack {
                    Spacer()
                    ProgressView()
                        .tint(.secondary)
                    Spacer()
                }
                .padding(.vertical, 20)
            } else if ingredientList.isEmpty {
                Text("Ingredients not listed.")
                    .foregroundStyle(.secondary)
                    .font(.callout)
                    .italic()
            } else {
                VStack(alignment: .leading, spacing: 6) {
                    ForEach(Array(ingredientList.enumerated()), id: \.element.id) { index, ingredient in
                        HStack(alignment: .top, spacing: 14) {
                            ZStack {
                                Circle()
                                    .fill(Color.gray.opacity(0.12))
                                    .frame(width: 26, height: 26)
                                
                                Text("\(index + 1)")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.secondary)
                            }
                            
                            HStack(spacing: 0) {
                                if let measure = ingredient.measure?.trimmingCharacters(in: .whitespacesAndNewlines), !measure.isEmpty {
                                    Text(measure)
                                        .font(.callout)
                                        .fontWeight(.medium)
                                        .foregroundStyle(.secondary)
                                    Text(" ")
                                }
                                Text(ingredient.name.trimmingCharacters(in: .whitespacesAndNewlines).capitalized)
                                    .font(.callout)
                                    .fontWeight(.regular)
                                    .foregroundStyle(.primary)
                            }
                            .multilineTextAlignment(.leading)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .padding(.vertical, 8)
                        .padding(.horizontal, 12)
                    }
                }
                .padding(.top, 8)
            }
        }
    }
}

private struct InstructionsSection: View {
    let meal: Meal?
    
    private var instructionSteps: [String] {
        guard let instructions = meal?.howToMake else { return [] }
        
        let steps = instructions
            .components(separatedBy: .newlines)
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        
        return steps
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Instructions")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.primary)

            if meal == nil {
                Text("Loading detailed instructions...")
                    .font(.body)
                    .lineSpacing(10)
                    .foregroundStyle(.primary)
                    .opacity(0.5)
                    .redacted(reason: .placeholder)
            } else if instructionSteps.count > 1 {
                VStack(alignment: .leading, spacing: 6) {
                    ForEach(Array(instructionSteps.enumerated()), id: \.offset) { index, step in
                        HStack(alignment: .top, spacing: 14) {
                            ZStack {
                                Circle()
                                    .fill(Color.gray.opacity(0.12))
                                    .frame(width: 26, height: 26)
                                
                                Text("\(index + 1)")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.top, 2)
                            
                            Text(step)
                                .font(.callout)
                                .lineSpacing(5)
                                .foregroundStyle(.primary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .padding(.vertical, 12)
                        .padding(.horizontal, 12)
                    }
                }
                .padding(.top, 8)
            } else {
                Text(meal?.howToMake ?? "")
                    .font(.body)
                    .lineSpacing(10)
                    .foregroundStyle(.primary)
            }
        }
    }
}

#Preview {
    NavigationStack {
        RecipeDetailView(mealID: "52772")
    }
}
