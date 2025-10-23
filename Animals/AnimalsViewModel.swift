//
//  AnimalsViewModel.swift
//  Animals
//
//  Created by Hava Bakrieva on 23/10/2025.
//


import Observation

@Observable class AnimalsViewModel {
    var animals : [Animal] = [
        Animal(name: "Cerf", image: "Cerf", fav: false),
        Animal(name: "Chat", image: "Chat", fav: false),
        Animal(name: "Chien", image: "Chien", fav: false),
        Animal(name: "Grenouille", image: "Grenouille", fav: false),
        Animal(name: "Lapin", image: "Lapin", fav: false),
        Animal(name: "Lion", image: "Lion", fav: false),
        Animal(name: "Panda", image: "Panda", fav: false),
        Animal(name: "Singe", image: "Singe", fav: false),
        Animal(name: "Vache", image: "Vache", fav: false)
        
    ]
    
    func toggleFavorite(for animal: Animal) {
           if let index = animals.firstIndex(where: { $0.id == animal.id }) {
               animals[index].fav.toggle()
           }
       }
    
}
