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
        HStack(){
            Text(fieldLeftHolder + (isRequired ? "*" : ""))
            Spacer()
            ZStack(){
                if fieldName.isEmpty {
                    Text(fieldPlaceHolder).foregroundColor(Color.gray).frame(width: 200,height: 30, alignment: .trailing)
                }
                TextField(fieldName, text: $fieldName).foregroundColor(Color.gray).frame(width: 200,height: 30, alignment: .trailing)
            }
        }
    }
}

struct SecureFieldsView: View {
    @Binding var fieldName: String
    @State var fieldPlaceHolder: String!
    @State var fieldLeftHolder: String!
    
    var body: some View {
        HStack(){
            Text(fieldLeftHolder)
            Spacer()
            ZStack(){
                if fieldName.isEmpty {
                    Text(fieldPlaceHolder).foregroundColor(Color.gray).frame(width: 200,height: 30, alignment: .trailing)
                }
                SecureField(fieldName, text: $fieldName).foregroundColor(Color.gray).frame(width: 200,height: 30, alignment: .trailing)
            }
        }
    }
}
