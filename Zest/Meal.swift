//
//  SwiftData.swift
//  Zest
//
//  Created by Ravija Vitharana on 2025-10-28.
//

import Foundation

//import SwiftData

//@Model
//class MealByID(mainIngredient:String) {
//    var mealID: String
//    var mealName: String
//    var mealMainIngredient: mainIngredient
//    var howToMake: String
//    init(mealID: String, mealName: String, mealMainIngredient: String, howToMake: String) {
//        self.mealID = mealID
//        self.mealName = mealName
//        self.mealMainIngredient = mealMainIngredient
//        self.howToMake = howToMake
//    }
//}
//@Model
//class MealByIngredient {
//    let mealID: MealByID
//}

struct Meal: Identifiable, Codable /*, Decodable*/{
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

struct MainIngredient: Identifiable, Codable, Hashable{
    var id: UUID = UUID()
    var selectedMealName: String
    var finalMealImage: String
    var finalMealID: String

    //    init(mainIngredient: String, finalMealImage: String, finalMealID: String) {
    //        self.mainIngredient = "strMeal"
    //        self.finalMealImage = "strMealThumb"
    //        self.finalMealID = "idMeal"
    //    }

    enum CodingKeys: String, CodingKey {
        case selectedMealName = "strMeal"
        case finalMealImage = "strMealThumb"
        case finalMealID = "idMeal"
    }
}

struct MealResponse: Codable {
    let meals: [MainIngredient]
}
