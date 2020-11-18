//
//  StatisticsContentView.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/17/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI

struct StatisticsContentView: View {
    
    @State private var receptiveState = false
    @State private var grammaticalState = false
    @State private var articulationState = false
    
    var body: some View {
            Form {
                Section(header: Text("INCLUDE CATEGORIES")) {
                    VStack(alignment: .leading) {
                       Categories(category: "Receptive & Expressive Language", status: $receptiveState)
                        Divider()
                            .frame(height: 1)
                            .foregroundColor(.secondary)
                        Categories(category: "Grammatical Questions", status: $grammaticalState)
                        Divider()
                            .frame(height: 1)
                            .foregroundColor(.secondary)
                        Categories(category: "Articulation Questions", status: $articulationState)
                    }
                }
            }
    }
}

struct StatisticsContentView_Previews: PreviewProvider {
    static var previews: some View {
        StatisticsContentView()
    }
}

struct Categories: View {
    
    var category: String
    @Binding var status: Bool
    
    var body: some View {
        HStack {
            Image(systemName: status ? "square" : "checkmark.square")
                .font(.title)
                .foregroundColor(.orange)
                .onTapGesture {
                    self.status.toggle()
                }
            
            Text(category)
        }
    }
    
}
