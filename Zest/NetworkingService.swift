//
//  NetworkingService.swift
//  Zest
//
//  Created by Ravija Vitharana on 2025-10-31.
//

import Combine
import Foundation
import SwiftUI
import UIKit

@MainActor
class NetworkingService: ObservableObject {
    @Published var mainMealIngredient: [MainIngredient] = []
    @Published var meals: [Meal] = []
    @Published var mealDetail: Meal?

    @Published var error: String?

    func searchMealByIngredient(mainIngredient: String) async {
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

                struct IngredientLookupResponse: Decodable {
                    let meals: [MainIngredient]?
                }
                let response = try JSONDecoder().decode(
                    IngredientLookupResponse.self,
                    from: data
                )
                print(response.meals)
                let meals = response.meals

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

    func searchMealByID(mealID: String) async {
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
                if let jsonString = String(data: data, encoding: .utf8) {
                    print(jsonString)
                    let _ = Data(jsonString.utf8)
                }

                struct MealLookupResponse: Decodable { let meals: [Meal]? }
                let response = try JSONDecoder().decode(
                    MealLookupResponse.self,
                    from: data
                )

                if let fetchedMeals = response.meals, !fetchedMeals.isEmpty {
                    meals = fetchedMeals
                    mealDetail = fetchedMeals.first
                } else {
                    meals = []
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
