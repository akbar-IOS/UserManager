//
//  SheetView.swift
//  UserManager
//
//  Created by Akbar Abdullo on 3/29/26.
//

import SwiftUI

struct SheetView: View {
    
    @Binding var name: String
    @Binding var age: String
    @Binding var employers : [Employer]
    
    var body: some View {
        NavigationStack{
            VStack{
                
                TextFieldEmployer(name: $name, imageOfTextField: "person", placholder: "Enter name")
        
                TextFieldEmployer(name: $age, imageOfTextField:"calendar.badge.clock", placholder: "Enter age")
                
                Button{
                    let newUser = Employer(name: name, age: age)
                    employers.append(newUser)
                    name = ""
                    age = ""
                }label: {
                    Text("Add User")
                        .frame(height: 50)
                        .frame(maxWidth:.infinity)
                        .background(.blue)
                        .foregroundStyle(.white)
                        .cornerRadius(10)
                        .padding()
                }
                
                
        
            }
            .navigationTitle("Add Employer")
        }
        
    }
}

struct TextFieldEmployer: View {
    @Binding var name : String
    var imageOfTextField: String
    var placholder:String
    
    
    var body: some View {
        HStack {
            Image(systemName:imageOfTextField)
                .foregroundColor(.gray)
            
            TextField(placholder, text: $name)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding()
    }
}

#Preview {
    SheetView(name: .constant(""), age: .constant("") , employers: .constant([]))
}

