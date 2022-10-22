//
//  VaccinationSubview.swift
//  MiddlePages
//
//  Created by Marcus Grant on 10/22/22.
//

import Foundation
import SwiftUI

struct VaccinationSubview: View {
    @State var fieldLeftHolder:String!
    @Binding var firstChoose: Int
    var body: some View {
        HStack(){
            Text(fieldLeftHolder)
            Spacer()
            VStack {
                Picker("", selection: $firstChoose) {
                    Text("Vaccinated").tag(0)
                    Text("Not Vaccinated").tag(1)
                    Text("TBD").tag(2)
                  
                }
                .pickerStyle(SegmentedPickerStyle())
                
                //                  Text("Value: \(favoriteColor)")
            }.padding()
            
        }    }
}

struct YesNoSubview: View {
    @State var fieldLeftHolder:String!
    @Binding var firstChoose: Int
    var body: some View {
        HStack(){
            Text(fieldLeftHolder)
            Spacer()
            VStack {
                Picker("", selection: $firstChoose) {
                    Text("Yes").tag(0)
                    Text("No").tag(1)
                  
                }
                .pickerStyle(SegmentedPickerStyle())
                
                //                  Text("Value: \(favoriteColor)")
            }.padding()
            
        }    }
}

struct SpanSubview: View {
    @State var fieldLeftHolder:String!
    @Binding var firstChoose: Int
    var body: some View {
        HStack(){
            Text(fieldLeftHolder)
            Spacer()
            VStack {
                Picker("", selection: $firstChoose) {
                    Text("Daily").tag(0)
                    Text("Weekly").tag(1)
                    Text("Monthly").tag(2)
                    Text("Quarterly").tag(3)
                    Text("Annual").tag(4)
                }
                .pickerStyle(SegmentedPickerStyle())
                
            }.padding()
            
        }    }
}
