//
//  AddView.swift
//  ToDoList
//
//  Created by Krishnanunni K A on 29/01/26.
//

import SwiftUI

struct AddView: View {
    @State var textFieldText = ""
    var body: some View {
        ScrollView{
            VStack{
                TextField("Type To Add Something..", text: $textFieldText)
                    .padding(.horizontal)
                    .frame(height: 55)
                    .background(Color(UIColor.systemGray5.cgColor))
                    .cornerRadius(10)
                
                Button {
                    
                } label: {
                    Text("Save".uppercased())
                        .foregroundStyle(.white)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(Color.accentColor)
                        .cornerRadius(10)
                }

                
            }
            .padding()
        }
        .navigationTitle("Add an Item 🖊️")
    }
}

#Preview {
    NavigationView{
        AddView()
    }
}
