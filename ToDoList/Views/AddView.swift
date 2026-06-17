//
//  AddView.swift
//  ToDoList
//
//  Created by Krishnanunni K A on 29/01/26.
//

import SwiftUI

struct AddView: View {
    @EnvironmentObject var listViewModel:ListViewModel
    @Environment(\.dismiss) var dismiss
    @State var textFieldText = ""
    @State var showAlert:Bool = false
    @State var message:String = ""
    
    var body: some View {
        ScrollView{
            VStack{
                TextField("Type To Add Something..", text: $textFieldText)
                    .padding(.horizontal)
                    .frame(height: 55)
                    .background(Color(UIColor.systemGray5.cgColor))
                    .cornerRadius(10)
                
                Button {
                    if isValid() {
                        listViewModel.addItem(title: textFieldText)
                        dismiss()
                    }else{
                        message = "Enter More Than 3 Characters"
                        showAlert.toggle()
                    }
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
        .alert(isPresented: $showAlert, content: presentAlert)
    }
    
    func isValid() -> Bool {
        if textFieldText.count > 3 {
            return true
        }else{
            return false
        }
    }
    
    func presentAlert() -> Alert {
        return Alert(title: Text(message))

    }
}

#Preview {
    NavigationView{
        AddView()
    }
}
