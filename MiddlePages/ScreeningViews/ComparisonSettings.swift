//
//  ComparisonSettings.swift
//  MiddlePages
//
//  Created by Ashani Sinha on 5/6/24.
//

import SwiftUI

struct ComparisonSettings: View {
    @State private var selectedOption = 0
    @State private var selectedOption1 = 0
    @State private var C = ""
    @State private var SeverityRange2 = ""
    @State private var CogAge1 = ""
    @State private var CogAge2 = ""
    @State private var Age = ""
    @State private var Age1 = ""
    @State private var City = ""
    @State private var ZipCode = ""
    @State private var Score1 = ""
    @State private var Score2 = ""

    @State private var CompareSimilar = false
    @State private var showAddCategorySheet = false
    @State private var newCategoryType = ""
    @State private var newCategoryValue = ""
    @State private var selectedOptions = [Bool](repeating: false, count: 4)
    @State private var categoryH = "" // New state for category H

    let options = ["1", "2", "3"]
    let severityOptions = ["Severe", "Needs Improvement", "Typical", "Above Typical"]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    Text("Comparison Settings")
                        .font(.inriaBold)
                    
                    HStack {
                        Button(" Child Selection ") {}
                            .font(.system(size: 25))
                            .background(Color.orange)
                            .foregroundColor(Color.black)
                            .cornerRadius(20)
                            .padding()
                        Button(" Neurological Mapping ") {}
                            .font(.system(size: 25))
                            .background(Color.orange)
                            .foregroundColor(Color.black)
                            .cornerRadius(20)
                            .padding()
                        Button(" Compare Similar ") {
                            CompareSimilar = true
                        }
                        .font(.system(size: 25))
                        .background(Color.orange)
                        .foregroundColor(Color.black)
                        .cornerRadius(20)
                        .padding()
                    }
                    
                    HStack {
                        Text("Types: ")
                            .padding()
                        Rectangle()
                            .frame(width: 10, height: 10)
                            .foregroundColor(.blue)
                        Text("Bar Chart         ")
                        
                        Rectangle()
                            .frame(width: 10, height: 10)
                            .foregroundColor(.gray)
                        Text("Scatter Plot         ")
                        
                        
                        Rectangle()
                            .frame(width: 10, height: 10)
                            .foregroundColor(.gray)
                        Text("Pie Chart         ")
                    }
                    
                    VStack(alignment: .leading, spacing: 20) {
                        HStack {
                            Text("A")
                                .font(.inria)
                                .frame(width: 20, alignment: .leading)
                            Text("Top weakest category")
                                .font(.inria)
                            Spacer()
                            Picker("Select Option", selection: $selectedOption) {
                                ForEach(0..<options.count) { index in
                                    Text(options[index])
                                        .tag(index)
                                        .font(.inria)
                                }
                            }
                            .pickerStyle(SegmentedPickerStyle())
                            .padding()
                        }
                        
                        HStack {
                            Text("B")
                                .font(.inria)
                                .frame(width: 20, alignment: .leading)
                            Text("Severity Level")
                                .font(.inria)
                            VStack(spacing: 10) {
                                Toggle(isOn: $selectedOptions[0]) {
                                    Text(severityOptions[0])
                                        .font(.system(size: 24))
                                }
                                Toggle(isOn: $selectedOptions[1]) {
                                    Text(severityOptions[1])
                                        .font(.system(size:24))
                                }
                                Toggle(isOn: $selectedOptions[2]) {
                                    Text(severityOptions[2])
                                        .font(.system(size:24))
                                }
                                Toggle(isOn: $selectedOptions[3]) {
                                    Text(severityOptions[3])
                                        .font(.system(size:24))
                                }
                            }
                            .padding(70)
                        }
                        
                        HStack {
                            Text("C")
                                .font(.inria)
                            Text("Cognitive Age")
                                .font(.inria)
                                .padding()
                            
                            TextField("_________", text: $CogAge1)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.inria)
                                .frame(width: 140)
                            Text("to")
                                .font(.inria)
                            TextField("_________", text: $CogAge2)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.inria)
                                .frame(width: 140)
                        }
                        
                        HStack {
                            Text("D")
                                .font(.inria)
                                .frame(width: 20, alignment: .leading)
                            Text("Biological Age")
                                .font(.inria)
                                .padding()
                            
                            TextField("_________", text: $Age)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.inria)
                                .frame(width: 140)
                            Text("to")
                                .font(.inria)
                            TextField("_________", text: $Age1)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.inria)
                                .frame(width: 140)
                            
                        }
                        
                        HStack {
                            Text("E")
                                .font(.inria)
                                .frame(width: 20, alignment: .leading)
                            Text("City")
                                .font(.inria)
                                .padding()
                            TextField("_________", text: $City)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.inria)
                                .frame(width: 140)
                        }
                        
                        HStack {
                            Text("F")
                                .font(.inria)
                                .frame(width: 20, alignment: .leading)
                            Text("Zip/Postal Code")
                                .font(.inria)
                                .padding()
                            TextField("_________", text: $ZipCode)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.inria)
                                .frame(width: 140)
                        }
                        HStack {
                            Text("G")
                                .font(.inria)
                                .frame(width: 20, alignment: .leading)
                            Text("Score Range")
                                .font(.inria)
                                .padding()
                            
                            TextField("_________", text: $Score1)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.inria)
                                .frame(width: 140)
                            Text("to")
                                .font(.inria)
                            TextField("_________", text: $Score2)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.inria)
                                .frame(width: 140)
                            
                        }
                        
                        // New H category
                        if !categoryH.isEmpty {
                            HStack {
                                Text("H")
                                    .font(.inria)
                                    .frame(width: 30, alignment: .leading)
                                Text(categoryH)
                                    .font(.inria)
                                Spacer()
                            }
                        }
                    }
                    .padding(40)
                }
                
                Menu {
                    Button(action: {
                        categoryH = "Hearing Passed"
                    }) {
                        Text("Hearing Passed")
                    }

                    Button(action: {
                        categoryH = "Vision Passed"
                    }) {
                        Text("  Vision Passed")
                    }
                } label: {
                    Label("Select an Option", systemImage: "arrowtriangle.down.fill")
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                
                Spacer()
            }
        }
        .navigationDestination(isPresented: $CompareSimilar) {
            MiddlePages.CompareSimilar()
        }
    }
}

#Preview {
    ComparisonSettings()
}
