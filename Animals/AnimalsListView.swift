import SwiftUI

struct AnimalsListView: View {
    var viewModel = AnimalsViewModel()
    
    var body: some View {
        let columns = [
            GridItem(.flexible()),
            GridItem(.flexible())
        ]
        
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(viewModel.animals) { animal in
                        NavigationLink(destination: AnimalsDetailView(animal: animal, viewModel: viewModel)) {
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
                                        Image(systemName: animal.fav ? "star.fill" : "star")
                                            .foregroundColor(animal.fav ? .yellow : .gray)
                                            .font(.system(size: 15))
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Animals")
        }
    }
}

#Preview {
    AnimalsListView()
}
