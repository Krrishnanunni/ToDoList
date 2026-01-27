//
//  ListRowView.swift
//  ToDoList
//
//  Created by Krishnanunni K A on 29/01/26.
//
import SwiftUI

struct ListRowView: View {
    var title :String
    var body: some View {
        HStack{
            Image(systemName: "checkmark.circle")
            Text(title)
            Spacer()
        }
    }
}


#Preview {
    ListRowView(title: "Test")
}
