//
//  SelectedMeal.swift
//  Zest
//
//  Created by Ravija Vitharana on 2025-10-29.
//

import SwiftUI

struct SelectedMeal: View {
    @State private var meals: [Meal] = []
    @State private var mealDetail:Meal?
    
    let selectedMeal: MainIngredient
    
    var body: some View {
        ScrollView{
            VStack (alignment: .leading){
                Text(selectedMeal.selectedMealName)
                    .font(.largeTitle)
                
                if let mealDetail =
                    mealDetail{
                    Text(mealDetail.howToMake)
                    //                AsyncImage(url: URL(string: selectedMeal.finalMealImage))
                    //                                    .scaledToFit()
                    
                }else{
                    Text("Error: No Meal Selected")
                }
            }
            .navigationBarTitle("Selected Meal")
            //        .toolbar{
            //            ToolbarItem(placement: .topBarLeading ){
            //                Button("left_arrow"){ dissmiss() }
            //            }
            //        }
            .task{
                await fetchMeal(mealID: selectedMeal.finalMealID)
            }
        }
    }
    
    func fetchMeal(mealID: String) async {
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
                
                struct MealLookupResponse: Decodable { let meals: [Meal] }
                let response = try JSONDecoder().decode(
                    MealLookupResponse.self,
                    from: data
                )
                meals = response.meals
                mealDetail = response.meals.first
                
            case 404:
                print("No data found")
            default:
                print("Failed with status code: \(http.statusCode)")
            }
        } catch {
            print(error.localizedDescription)
        }
    }
    
    func SelectedMealDetails(meal: Meal) -> some View {
        let mealID_ = meal.mealID
        return VStack {
            Text(meal.mealName)
                .font(.largeTitle)
        }
    }
}

//#Preview {
//    SelectedMeal()
//}
