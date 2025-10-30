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

    @State private var mealID: String = ""
    @State private var mainIngredientValue: String = ""

    @State private var idOfTheSelected: UUID?

    // This 'path' will control our navigation
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            VStack {

                TextField("Main Ingredient", text: $mainIngredientValue)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                Button("Find Meals") {
                    //                    let apiMealIngredients = "https://www.themealdb.com/api/json/v1/1/filter.php?i=\(mainIngredient)"
                    Task {
                        let _ = await mealSearchByIngredient(
                            mainIngredient: mainIngredientValue
                        )

                    }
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

                //                                /// Print the JSON
                //                                if let jsonString = String(data: data, encoding: .utf8) {
                //                                    print(jsonString)
                //                                }
                //                print("Data: ", data)

                //                let mealData = try JSONDecoder().decode(
                //                    [MainIngredient].self,
                //                    from: data
                //                )
                //                mainMealIngredient = mealData

                let response = try JSONDecoder().decode(
                    MealResponse.self,
                    from: data
                )
                mainMealIngredient = response.meals

            case 404:
                print("No meals found")
            default:
                print("Error")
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
                struct MealLookupResponse: Decodable { let meals: [Meal] }
                let response = try JSONDecoder().decode(
                    MealLookupResponse.self,
                    from: data
                )
                meals = response.meals

            case 404:
                print("No data found")
            default:
                print("Failed with status code: \(http.statusCode)")
            }
        } catch {
            print(error.localizedDescription)
        }
    }
}

#Preview {
    ContentView()
}
