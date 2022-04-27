//
//  ChildGenderField.swift
//  Register_SwiftUI
//
//  Created by belal medhat on 05/10/2021.
//

import SwiftUI
struct ChildGenderField: View {
    
    @State var fieldLeftHolder:String!
    @Binding var firstChoose: Int
    var body: some View {
        HStack(){
            Text(fieldLeftHolder)
            Spacer()
            VStack {
                Picker("", selection: $firstChoose) {
                    Text("Male").tag(0)
                    Text("Female").tag(1)
                    Text("Other").tag(2)
                }
                .pickerStyle(SegmentedPickerStyle())
                
            }.padding()
            
        }
        
        
    }
    
}

//struct ChildGenderField_Previews: PreviewProvider {
//    static var previews: some View {
//        ChildGenderField()
//    }
//}
