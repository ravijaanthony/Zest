import Foundation
import SwiftData

@Model
class FavoriteRecipe {
    
    @Attribute(.unique) var recipeID: String
    
    var name: String
    var thumbnailURL: String
    
    init(recipeID: String, name: String, thumbnailURL: String) {
        self.recipeID = recipeID
        self.name = name
        self.thumbnailURL = thumbnailURL
    }
}
