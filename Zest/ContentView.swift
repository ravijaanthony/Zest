//
//  ContentView.swift
//  Zest
//
//  Created by Ravija Vitharana on 2025-10-28.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var networkingService = NetworkingService()

    @State private var selectedMeal: MainIngredient?

    //    @State private var error: String?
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
                    networkingService.error = nil
                    hasSearched = true
                    Task {
                        let _ = await networkingService.searchMealByIngredient(
                            mainIngredient: mainIngredientValue
                        )

                    }
                }
                .buttonStyle(.borderedProminent)

                if let error = networkingService.error {
                    Text(error)
                        .foregroundStyle(.secondary)
                }

                List(networkingService.mainMealIngredient) { meal in
                    Button(action: {
                        Task {
                            // set the selected meal to trigger navigation
                            selectedMeal = meal
                            print("Selected meal ID is \(meal.finalMealID)")

                            await networkingService.searchMealByID(
                                mealID: meal.finalMealID
                            )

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
}

#Preview {
    ContentView()
}
