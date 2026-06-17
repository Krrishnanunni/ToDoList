//
//  File.swift
//  ToDoList
//
//  Created by Krishnanunni K A on 29/01/26.
//

import Foundation
struct ItemModel:Identifiable {
    
    let id: String = UUID().uuidString
    let title: String
    let isCompleted: Bool
    
}
