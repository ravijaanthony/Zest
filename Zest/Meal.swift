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

struct Meal:Identifiable, Codable/*, Decodable*/{
    var id: UUID = UUID()
    let mealID: String
    let mealName: String
    let mealMainIngredient: String
    let howToMake: String
}
