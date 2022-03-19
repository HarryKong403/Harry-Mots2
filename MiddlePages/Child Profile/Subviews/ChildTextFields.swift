//
//  ChildTextFields.swift
//  Register_SwiftUI
//
//  Created by belal medhat on 05/10/2021.
//

import SwiftUI

struct TextFieldsView:View {
            
            @Binding var fieldName:String
            @State var fieldPlaceHolder:String!
            @State var fieldLeftHolder:String!
            var body: some View {

            HStack(){
                Text(fieldLeftHolder)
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

//struct TextFieldsView_Previews: PreviewProvider {
//    static var previews: some View {
//        TextFieldsView()
//    }
//}
