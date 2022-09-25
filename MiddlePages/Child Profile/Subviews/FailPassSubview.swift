//
//  FailPassSubview.swift
//  Register_SwiftUI
//
//  Created by belal medhat on 06/10/2021.
//

import SwiftUI

struct FailPassSubview: View {
    @State var fieldLeftHolder:String!
    @Binding var firstChoose: Int
    var body: some View {
        HStack(){
            Text(fieldLeftHolder)
            Spacer()
            VStack {
                Picker("", selection: $firstChoose) {
                    Text("TBD").tag(0)
                    Text("Pass").tag(1)
                    Text("Fail").tag(2)
                  
                }
                .pickerStyle(SegmentedPickerStyle())
                
            }.padding()
            
        }    }
}

//struct FailPassSubview_Previews: PreviewProvider {
//    static var previews: some View {
//        FailPassSubview()
//    }
//}
