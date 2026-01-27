//
//  SwiftUIView.swift
//  ToDoList
//
//  Created by Krishnanunni K A on 27/01/26.
//

import SwiftUI

struct ListView: View {
    var items: [String] = [
        "this is First item",
        "this is second item",
        "this is Third item",
    ]
    var body: some View {
        List {
            ForEach(items, id: \.self) { item in
                ListRowView(title: item)
            }
        }
        .listStyle(.plain)
        .navigationTitle("Todo List 📝")
        .navigationBarItems(leading: EditButton(),
                            trailing : NavigationLink(destination: AddView()) { Text("Add") })
    }
}



#Preview {
    NavigationView{
        ListView()
    }
}

