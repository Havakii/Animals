import SwiftUI

struct AnimalsDetailView: View {
    let animal: Animal
    @Bindable var viewModel: AnimalsViewModel
    
    var body: some View {
        VStack {
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.yellow)
                    .frame(width: 140, height: 140)
                Image(animal.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 130, height: 130)
                    .clipped()
                    .padding()
            }
            
            HStack {
                Text(animal.name)
                    .font(.subheadline)
                    .foregroundStyle(Color.black)
                
                Button {
                    viewModel.toggleFavorite(for: animal)
                } label: {
                    Image(systemName: (viewModel.animals.first { $0.id == animal.id }?.fav ?? false)
                          ? "star.fill" : "star")
                        .foregroundColor((viewModel.animals.first { $0.id == animal.id }?.fav ?? false)
                                         ? .yellow : .gray)
                        .font(.system(size: 20))
                }
            }
        }
    }
}

#Preview {
    AnimalsDetailView(animal: animals[0], viewModel: AnimalsViewModel())
}
