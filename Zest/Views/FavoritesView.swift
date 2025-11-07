import SwiftUI

struct FavoritesView: View {

    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "No Favorites Yet",
                systemImage: "heart",
                description: Text("Your saved favorites will appear here.")
            )
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    FavoritesView()
}
