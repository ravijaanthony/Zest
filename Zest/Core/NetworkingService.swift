//
//  NetworkingService.swift
//  Zest
//
//  Created by Ravija Vitharana on 2025-10-31.
//

import Foundation
import Combine

enum NetworkError: Error {
    case badURL
    case badResponse
    case decodingError
    case noData
}

class NetworkingService {

    func fetchRecipes(ingredient: String) async throws -> [MainIngredient] {

            let encodedSearchTerm = ingredient.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            let apiURL = "https://www.themealdb.com/api/json/v1/1/search.php?s=\(encodedSearchTerm)"
            // -----------------------------------

            guard let url = URL(string: apiURL) else {
                throw NetworkError.badURL
            }

            let (data, response) = try await URLSession.shared.data(from: url)

            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                throw NetworkError.badResponse
            }

            do {
                let response = try JSONDecoder().decode(MealResponse.self, from: data)
                return response.meals ?? []
            } catch {
                print("Decoding Error: \(error)")
                throw NetworkError.decodingError
            }
        }

    func fetchRecipeDetails(id: String) async throws -> Meal {
        let apiURL = "https://www.themealdb.com/api/json/v1/1/lookup.php?i=\(id)"
        
        guard let url = URL(string: apiURL) else {
            throw NetworkError.badURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw NetworkError.badResponse
        }

        do {
            struct MealDetailResponse: Decodable {
                let meals: [Meal]?
            }

            let response = try JSONDecoder().decode(MealDetailResponse.self, from: data)
            
            if let meal = response.meals?.first {
                return meal
            } else {
                throw NetworkError.noData
            }
        } catch {
            throw NetworkError.decodingError
        }
    }
}
