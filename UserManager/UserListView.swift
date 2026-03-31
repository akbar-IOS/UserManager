//
//  ContentView.swift
//  UserManager
//
//  Created by Akbar Abdullo on 3/28/26.
//

import SwiftUI

struct Employer: Identifiable {
    let id = UUID()
    let name: String
    let age:String
}

struct UserListView: View {
    
    
    @State var name = ""
    @State var age = ""
    @State var employers: [Employer] = []
    @State var showAddUserSheet = false
    
    var body: some View {
    
            NavigationView{
                VStack(alignment: .leading){
                    VStack{
                        ButtonView(imageName:"person.badge.plus", nameOfButton: "Add User" , colorOfButton: .blue) {
                            showAddUserSheet = true
                        }
//                        ButtonView(imageName:"person.text.rectangle", nameOfButton: "List Users" , colorOfButton: .green) {
//                            print("List Users tapped")
//                        }
//                        ButtonView(imageName:"pencil.circle", nameOfButton: "Update First User" , colorOfButton: .yellow) {
//                            print("Update First User tapped")
//                        }
//                        ButtonView(imageName:"trash", nameOfButton: "Delete First User" , colorOfButton: .red) {
//                            print("Delete First User tapped")
//                        }
                    }.sheet(isPresented: $showAddUserSheet) {
                        SheetView(name: $name, age: $age, employers: $employers)
                    }
                    
        
                 
                    
                    Spacer()
                    
                    
                    ZStack {
                        Color(.systemGray6) 
                            .ignoresSafeArea()
                        
                        List {
                            ForEach(employers) {employer in
                                HStack {
                                    Text(employer.name)
                                    Spacer()
                                    Text(employer.age)
                                }
                            }
                            .onDelete { indexSet in
                                employers.remove(atOffsets: indexSet)
                            }
                        }
                        .listStyle(.insetGrouped)
                        .scrollContentBackground(.hidden)
                        .padding(.top , 30)
                        .background(Color(.systemGray6))
                    }
                    
                }
                .navigationTitle("User Management")
            }
    }
}

struct ButtonView : View{
    
    var imageName: String
    var nameOfButton:String
    var colorOfButton:Color
    var action : () -> Void
    
    var body: some View{
        
        VStack(alignment: .leading){
            Button(action: action) {
                HStack{
                    Image(systemName:imageName)
                    Text(nameOfButton)
                }
                .frame(height: 50)
                .frame(maxWidth:.infinity)
                .background(colorOfButton)
                .foregroundStyle(.white)
                .cornerRadius(10)
            }
            .padding(.horizontal)
            .padding(.top,10)
           
        }
        
    }
}

#Preview {
    UserListView()
}

