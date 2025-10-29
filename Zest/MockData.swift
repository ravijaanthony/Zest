//
//  MockData.swift
//  Zest
//
//  Created by Development Laptop on 2025-10-29.
//

import Foundation

struct RecipeSummary: Identifiable {
    let id: String
    let name: String
    let thumbnailURL: String
    let category: String
}

struct mockDataStorage {
    
    static let summaries: [RecipeSummary] = [
        RecipeSummary(id: "52875", name: "Chicken Ham and Leek Pie", thumbnailURL: "https://www.themealdb.com/images/media/meals/xrrtss1511555269.jpg", category: "Pie"),
        RecipeSummary(id: "52834", name: "Beef Stroganoff", thumbnailURL: "https://www.themealdb.com/images/media/meals/svprys1511176755.jpg", category: "Beef"),
        RecipeSummary(id: "52982", name: "Spaghetti Alla Carbonara", thumbnailURL: "https://www.themealdb.com/images/media/meals/llcbn01574260722.jpg", category: "Pasta"),
        RecipeSummary(id: "52771", name: "Spicy Arrabiata Penne", thumbnailURL: "https://www.themealdb.com/images/media/meals/ustsqw1468250014.jpg", category: "Pasta")
    ]
}
