//
//  ContentView.swift
//  Zest
//
//  Created by Ravija Vitharana on 2025-10-28.
//

import SwiftUI

struct ContentView: View {
    @State private var meals: [Meal] = []
    @State private var mainMealIngredient: [MainIngredient] = []
    @State private var selectedMeal: MainIngredient?

    @State private var error: String?
    @State private var hasSearched = false

    @State private var mealID: String = ""
    @State private var mainIngredientValue: String = ""

    @State private var idOfTheSelected: UUID?

    // This 'path' will control our navigation
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            VStack {

                TextField("Search by Ingredient", text: $mainIngredientValue)
                    .textFieldStyle(.roundedBorder)
                    .padding()

                Button("Search Meals") {
                    error = nil
                    hasSearched = true
                    Task {
                        let _ = await mealSearchByIngredient(
                            mainIngredient: mainIngredientValue
                        )

                    }
                }
                .buttonStyle(.borderedProminent)
                
                
                if let error = error {
                    Text(error)
                        .foregroundStyle(.secondary)
                }

                List(mainMealIngredient) { meal in
                    Button(action: {
                        Task {
                            // set the selected meal to trigger navigation
                            selectedMeal = meal
                            print("Selected meal ID is \(meal.finalMealID)")

                            await fetchMeal(mealID: meal.finalMealID)

                            path.append(meal)
                        }
                    }) {
                        Text(meal.selectedMealName)
                    }
                }
                // destination for when a meal is selected
                .navigationDestination(for: MainIngredient.self) { meal in
                    SelectedMeal(selectedMeal: meal)  // open new screen
                }
                .navigationTitle("Find Meal")

            }
        }
        .padding()
    }

    private func mealSearchByIngredient(mainIngredient: String) async {
        let apiMealIngredients =
            "https://www.themealdb.com/api/json/v1/1/filter.php?i=\(mainIngredient)"

        guard let url = URL(string: apiMealIngredients) else { return }

        do {
            let (data, response): (Data, URLResponse) =
                try await URLSession.shared.data(from: url)

            guard let http = response as? HTTPURLResponse else {
                print("Invalid URL")
                return
            }

            switch http.statusCode {
            case 200:
                print("Success")

                struct IngredientLookupResponse: Decodable { let meals: [MainIngredient]? }
                let response = try JSONDecoder().decode(IngredientLookupResponse.self, from: data)
                if let meals = response.meals, !meals.isEmpty {
                    mainMealIngredient = meals
                    error = nil
                } else {
                    mainMealIngredient = []
                    error = "No meals found for \"\(mainIngredient)\"."
                }

            case 404:
                print("No meals found")
                mainMealIngredient = []
                error = "No meals found for \"\(mainIngredient)\"."
            
            default:
                print("Error")
                error = "Something went wrong. Please try again."
            }

        } catch {
            print(error.localizedDescription)
        }
    }

    private func fetchMeal(mealID: String) async {
        let apiMeal =
            "https://www.themealdb.com/api/json/v1/1/lookup.php?i=\(mealID)"

        guard let url = URL(string: apiMeal) else { return }

        do {
            let (data, response): (Data, URLResponse) =
                try await URLSession.shared.data(from: url)

            guard let http = response as? HTTPURLResponse else {
                print("Invalid URL")
                return
            }

            switch http.statusCode {
            case 200:
                print("Success")
                struct MealLookupResponse: Decodable { let meals: [Meal]? }
                let response = try JSONDecoder().decode(MealLookupResponse.self, from: data)
                if let fetchedMeals = response.meals, !fetchedMeals.isEmpty {
                    meals = fetchedMeals
                } else {
                    meals = []
                    error = "Unable to load meal details right now."
                }

            case 404:
                print("No data found")
                meals = []
                error = "Unable to load meal details right now."
                
            default:
                print("Failed with status code: \(http.statusCode)")
                error = "Something went wrong. Please try again."
            }
        } catch {
            print("Error catch: \(error.localizedDescription)")
        }
    }
}

#Preview {
    ContentView()
}
