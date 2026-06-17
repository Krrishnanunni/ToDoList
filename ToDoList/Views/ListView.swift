//
//  SwiftUIView.swift
//  ToDoList
//
//  Created by Krishnanunni K A on 27/01/26.
//

import SwiftUI

struct ListView: View {
    @EnvironmentObject var listViewModel: ListViewModel
    
    var body: some View {
        
        List {
            
            ForEach(listViewModel.items) { item in
                
                ListRowView(item: item)
                
            }
            .onDelete(perform: listViewModel.deleteItem)
            .onMove(perform: listViewModel.moveItem)
            
        }
        .listStyle(PlainListStyle())
        .navigationTitle("Todo List 📝")
        .navigationBarItems(leading: EditButton(),
                            trailing : NavigationLink(
                                destination: AddView()
                            ) { Text("Add") })
    }
  
}



#Preview {
    NavigationView{
        ListView()
    }
    .environmentObject(ListViewModel())
}

