import SwiftUI

struct RecipeCardView: View {
    
    let mainIngredient: MainIngredient

    var body: some View {
        HStack(spacing: 16) {
            
            AsyncImage(url: URL(string: mainIngredient.finalMealImage)) { phase in
                switch phase {
                case .empty:
                    placeholderView
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                case .failure:
                    failureView
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 85, height: 85)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

            VStack(alignment: .leading, spacing: 8) {
                Text(mainIngredient.selectedMealName)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .lineLimit(2)
                    .foregroundStyle(.primary)
                
                Text(mainIngredient.mealCategory)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding(.vertical, 4)
                    .padding(.horizontal, 10)
                    .background(
                        Capsule()
                            .fill(Color(red: 1.0, green: 0.49, blue: 0.0).opacity(0.12))
                    )
                    .foregroundColor(Color(red: 1.0, green: 0.49, blue: 0.0))
            }
            
            Spacer()
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 4)
    }
    
    private var placeholderView: some View {
        RoundedRectangle(cornerRadius: 14, style: .continuous)
            .frame(width: 85, height: 85)
            .foregroundStyle(.gray.opacity(0.2))
            .overlay {
                ProgressView()
                    .tint(.secondary)
            }
    }
    
    private var failureView: some View {
        RoundedRectangle(cornerRadius: 14, style: .continuous)
            .frame(width: 85, height: 85)
            .foregroundStyle(.gray.opacity(0.08))
            .overlay {
                Image(systemName: "fork.knife.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.tertiary)
            }
    }
}
