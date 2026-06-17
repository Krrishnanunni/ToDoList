//
//  ListRowView.swift
//  ToDoList
//
//  Created by Krishnanunni K A on 29/01/26.
//
import SwiftUI

struct ListRowView: View {
    let item: ItemModel
    var body: some View {
        HStack{

            Image(systemName: item.isCompleted ? "checkmark.circle" : "circle" )
            Text(item.title)
            Spacer()
        }
        .font(.title2)
        .padding(.vertical,8)
    }
}


struct ListRowView_Previews: PreviewProvider{
    static var item1 = ItemModel(title: "tes2t", isCompleted: true)
    static var item2 = ItemModel(title: "test", isCompleted: false)
    static var previews: some View{
        Group{
            ListRowView(item: item1)
            ListRowView(item: item2)
        }
        .previewLayout(.sizeThatFits)
    }
}
