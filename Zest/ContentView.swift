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

                //                Section(header: Text("Search for a meal by its ID")) {
                //                    TextField("Meal ID", text: $mealID)
                //                        .textFieldStyle(RoundedBorderTextFieldStyle())
                //                    Button("Search") {
                //                        Section(
                //                            header: Text(
                //                                "Search for meals by their main ingredient"
                //                            )
                //                        ) {
                //                        }
                //                    }
                //
                //                }

                //                NavigationStack{

                //                    List( /*mainMealIngredient, id: \.self/*, selection: $idOfTheSelected*/*/
                //                    ) { /*meal in*/
                //                        ForEach(
                //                            mainMealIngredient,
                //                            id: \.self /*, selection: $idOfTheSelected*/
                //                        ) { meal in
                //                            NavigationLink(value: meal) {
                //                                //                                Text(meal.finalMealID)
                //                                Text(meal.selectedMealName)
                //
                //                                //                    ForEach($mainMealIngredient) { meal in
                //
                //                                //                        fetchMeal(mealID: meal.finalMealID)
                //                                //                        .onSuccess { meal in
                //                                //                                print("Meal: \(meal)")
                //                                //                            }
                //
                //                                VStack(alignment: .leading) {
                //                                    let mainIngredient = meal.selectedMealName
                //                                    let finalMealID = meal.finalMealID
                //                                    //                            print(mainIngredient[selectedMeal])
                //                                    //                            Text(mainIngredient)
                //                                    //                            Text(finalMealID)
                //
                //                                    //                            Text(
                //                                    //                                "Main Ingredient: \(meal.mainIngredient)"
                //                                    //                            )
                //                                    //                            Text("Meal ID: \(meal.finalMealID)")
                //                                    //                                    Image(meal.finalMealImage)
                //                                    //                                        .resizable()
                //                                    //                                        .scaledToFit()
                //
                //                                }
                //                            }
                //                            //                            .navigationDestination(for: [MainIngredient].self) {
                //                            //                                mealType in
                //                            //                                SelectedMeal(selectedMeal: mealType)
                //                            //                                //                    }
                //                            //                            }
                //                            //                            .padding()
                //
                ////                            .onChange(of: selectedMeal) { oldValue, newValue in
                ////                                if let meal = newValue {
                ////                                    Task {
                ////                                        await fetchMeal(mealID: meal)
                ////                                    }
                ////                                }
                ////
                ////                            }
                //                        }
                //                    }
                //                    .navigationTitle("Find Meal")

                List(mainMealIngredient) { meal in
                    //                                    NavigationLink(value: meal) {
                    //                                        Text(meal.selectedMealName)
                    //                                    }
                    Button(action: {
                        Task{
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
                // 👇 destination for when a meal is selected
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

