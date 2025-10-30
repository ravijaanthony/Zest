//
//  SwiftData.swift
//  Zest
//
//  Created by Ravija Vitharana on 2025-10-28.
//

import Foundation

struct Meal: Identifiable, Codable /*, Decodable*/ {
    var id: UUID = UUID()
    var mealID: String
    var mealName: String
    var mealMainIngredient: String
    var howToMake: String

    enum CodingKeys: String, CodingKey {
        case mealID = "idMeal"
        case mealName = "strMeal"
        case mealMainIngredient = "strCategory"
        case howToMake = "strInstructions"
    }
}

struct MainIngredient: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var selectedMealName: String
    var finalMealImage: String
    var finalMealID: String

    enum CodingKeys: String, CodingKey {
        case selectedMealName = "strMeal"
        case finalMealImage = "strMealThumb"
        case finalMealID = "idMeal"
    }
}

struct MealResponse: Codable {
    let meals: [MainIngredient]
}
