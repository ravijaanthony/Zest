//
//  ContentView.swift
//  Zest
//
//  Created by Ravija Vitharana on 2025-10-28.
//

import SwiftUI

struct ContentView: View {
    @State private var meals: [Meal] = []
    
    @State private var mealID: String = ""
    @State private var mainIngredient: String = ""

    var body: some View {
        let apiMealIngredients =
            "https://www.themealdb.com/api/json/v1/1/filter.php?i=\(mainIngredient)"
        VStack {
            Form {
                TextField("Main Ingredient", text: $mainIngredient)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                Section(header: Text("Search for a meal by its ID")) {
                    TextField("Meal ID", text: $mealID)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    Button("Search") {
                        Section(
                            header: Text(
                                "Search for meals by their main ingredient"
                            )
                        ) {
                        }
                    }

                }
            }
        }
        .padding()
    }
    private func mealSearchByIngredient() async {
        
    }

    private func fetchMeal(mealID: String) async {
        let apiMeal =
            "https://www.themealdb.com/api/json/v1/1/lookup.php?i=\(mealID)"

        guard let url = URL(string: apiMeal) else { return }

        //        URLSession.shared.dataTask(with: url) { data, response, error in
        //            guard let data = data, error == nil else { return }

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
                let dataDecode = try JSONDecoder().decode(
                    [Meal].self,
                    from: data
                )
                meals = dataDecode
                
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
