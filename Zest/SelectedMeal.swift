//
//  SelectedMeal.swift
//  Zest
//
//  Created by Ravija Vitharana on 2025-10-29.
//

import SwiftUI

struct SelectedMeal: View {
    @StateObject private var networkingService = NetworkingService()

    let selectedMeal: MainIngredient

    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text(selectedMeal.selectedMealName)
                    .font(.largeTitle)

                if let mealDetail =
                    networkingService.mealDetail
                {
                    Text(mealDetail.howToMake)
                } else {
                    Text("Error: No Meal Selected")
                }
            }
            .navigationBarTitle("Selected Meal")
            .task {
                await networkingService.searchMealByID(
                    mealID: selectedMeal.finalMealID
                )
            }
        }
    }

    func SelectedMealDetails(meal: Meal) -> some View {
        _ = meal.mealID
        return VStack {
            Text(meal.mealName)
                .font(.largeTitle)
        }
    }
}

//#Preview {
//    SelectedMeal()
//}
