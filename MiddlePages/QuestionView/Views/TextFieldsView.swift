//
//  TextFieldsView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 12/24/22.
//

import Foundation
import SwiftUI

struct TextFieldsView: View {
    @Binding var fieldName: String
    @State var fieldPlaceHolder: String!
    @State var fieldLeftHolder: String!
    
    var isRequired = false
    
    var body: some View {
        Section(header: HStack {
            Text(fieldLeftHolder)
                .foregroundColor(.black)
            if isRequired == true {
                Text("*")
                    .foregroundColor(.red)
            }
        }) {
            ZStack(alignment: .leading){
                if fieldName.isEmpty {
                    Text(fieldPlaceHolder)
                        .foregroundColor(Color.gray)
                }
                TextField(fieldName, text: $fieldName)
            }
            .padding()
            .foregroundColor(Color.black)
            .background(Color.background)
            .overlay(RoundedRectangle(cornerRadius: 14)
                .stroke(Color.black)
            )
            .listRowBackground(Color.background)
            .padding(.top, -10)
        }
        .textCase(nil)
    }
}

struct SecureFieldsView: View {
    @Binding var fieldName: String
    @State var fieldPlaceHolder: String!
    @State var fieldLeftHolder: String!
    
    var isRequired = false
    
    var body: some View {
        HStack(){
            SecureField(fieldName, text: $fieldName)
                .padding()
                .foregroundColor(Color.black)
                .background(Color.background)
                .overlay(RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.black)
                )
        }
        .listRowBackground(Color.background)
        .padding(.top, -10)
    }
}
