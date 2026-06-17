//
//  ListViewModel.swift
//  ToDoList
//
//  Created by Krishnanunni K A on 30/01/26.
//
import Foundation
internal import Combine
import SwiftUI


class ListViewModel: ObservableObject {
    @Published var items:[ItemModel] = []
    
    init() {
        getData()
    }
    
    
    func getData(){
        
        let newItems = [
            ItemModel(title: "this is First item" , isCompleted: true),
            ItemModel(title: "this is second item", isCompleted: false),
            ItemModel(title: "this is Third item" , isCompleted: true),
        ]
        
        
        items.append(contentsOf: newItems)
    }
    
    func deleteItem(atOffsets: IndexSet){
        items.remove(atOffsets: atOffsets)
    }
    
    func moveItem(fromOffsets: IndexSet,toOffset: Int){
        items.move(fromOffsets: fromOffsets, toOffset: toOffset)
    }
    
    func addItem(title: String){
        items.append(ItemModel(title: title, isCompleted: false))
    }
    
    
}
