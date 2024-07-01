//
//  ComparisonSettings.swift
//  MiddlePages
//
//  Created by Ashani Sinha on 5/6/24.
//

import SwiftUI

struct Category {
    var type: String
    var value: String
}

//struct ComparisonSettings : View {
//    @State private var selectedOption = 0
//    @State private var selectedOption1 = 0
//    @State private var C = ""
//    @State private var SeverityRange2 = ""
//    @State private var CogAge1 = ""
//    @State private var CogAge2 = ""
//    @State private var Age = ""
//    @State private var City = ""
//    @State private var ZipCode = ""
//
//    @State private var CompareSimilar = false
//    let options = ["1", "2", "3"]
//    let severityOptions = ["Severe", "Needs Improvement", "Typical", "Above Typical"]
//
//    var body: some View {
//        NavigationStack {
//            VStack {
//                Text("Comparison Settings")
//                    .font(.inriaBold)
//                
//                HStack {
//                    Button(" Child Selection ") {}
//                        .font(.system(size: 25))
//                        .background(Color.orange)
//                        .foregroundColor(Color.black)
//                        .cornerRadius(20)
//                        .padding()
//                    Button(" Neurological Mapping ") {}
//                        .font(.system(size: 25))
//                        .background(Color.orange)
//                        .foregroundColor(Color.black)
//                        .cornerRadius(20)
//                        .padding()
//                    Button(" Compare Similar ") {
//                        CompareSimilar = true
//                    }
//                        .font(.system(size: 25))
//                        .background(Color.orange)
//                        .foregroundColor(Color.black)
//                        .cornerRadius(20)
//                        .padding()
//                }
//                
//                HStack {
//                    Text("Types: ")
//                        .padding()
//                    Rectangle()
//                        .frame(width: 10, height: 10)
//                        .foregroundColor(.blue)
//                    Text("Bar Chart         ")
//                    
//                    Rectangle()
//                        .frame(width: 10, height: 10)
//                        .foregroundColor(.gray)
//                    Text("Scatter Plot         ")
//                    
//                    Rectangle()
//                        .frame(width: 10, height: 10)
//                        .foregroundColor(.gray)
//                    Text("Radar Plot         ")
//                    
//                    Rectangle()
//                        .frame(width: 10, height: 10)
//                        .foregroundColor(.gray)
//                    Text("Pie Chart         ")
//                }
//                
//                VStack(alignment: .leading, spacing: 20) {
//                    HStack {
//                        Text("A")
//                            .font(.inria)
//                            .frame(width: 20, alignment: .leading)
//                        Text("Top weakest category")
//                            .font(.inria)
//                         Spacer()
//                        Picker("Select Option", selection: $selectedOption) {
//                            ForEach(0..<options.count) { index in
//                                Text(options[index])
//                                    .tag(index)
//                                    .font(.inria)
//                            }
//                        }
//                        .pickerStyle(SegmentedPickerStyle())
//                        .padding()
//                    }
//                    
//                    HStack {
//                        Text("B")
//                            .font(.inria)
//                            .frame(width: 20, alignment: .leading)
//                        Text("Severity Level")
//                            .font(.inria)
//                        Spacer()
//                        Picker("Select Option", selection: $selectedOption1) {
//                            ForEach(0..<severityOptions.count) { index in
//                                Text(severityOptions[index])
//                                    .tag(index)
//                                    .font(.system(size: 24))
//                            }
//                        }
//                        .pickerStyle(MenuPickerStyle())
//                        .padding()
//                    }
//                    
//                    
//                    HStack {
//                        Text("C")
//                            .font(.inria)
//                        Text("Cognitive Age")
//                            .font(.inria)
//                            .padding()
//
//                        TextField("_________", text: $CogAge1)
//                            .textFieldStyle(RoundedBorderTextFieldStyle())
//                            .font(.inria)
//                            .frame(width: 140)
//                        Text("to")
//                            .font(.inria)
//                        TextField("_________", text: $CogAge2)
//                            .textFieldStyle(RoundedBorderTextFieldStyle())
//                            .font(.inria)
//                            .frame(width: 140)
//                    }
//                    
//                    HStack {
//                        Text("D")
//                            .font(.inria)
//                            .frame(width: 20, alignment: .leading)
//                        Text("Age")
//                            .font(.inria)
//                            .padding()
//                        TextField("_________", text: $Age)
//                            .textFieldStyle(RoundedBorderTextFieldStyle())
//                            .font(.inria)
//                            .frame(width: 140)
//
//                    }
//                    
//                    HStack {
//                        Text("E")
//                            .font(.inria)
//                            .frame(width: 20, alignment: .leading)
//                        Text("City")
//                            .font(.inria)
//                            .padding()
//                        TextField("_________", text: $City)
//                            .textFieldStyle(RoundedBorderTextFieldStyle())
//                            .font(.inria)
//                            .frame(width: 140)
//                    }
//                    
//                    HStack {
//                        Text("F")
//                            .font(.inria)
//                            .frame(width: 20, alignment: .leading)
//                        Text("Zip/Postal Code")
//                            .font(.inria)
//                            .padding()
//                        TextField("_________", text: $ZipCode)
//                            .textFieldStyle(RoundedBorderTextFieldStyle())
//                            .font(.inria)
//                            .frame(width: 140)
//                    }
//
//
//                }
//                .padding(40)
//                Button(action: {},
//                       label : {Image(systemName: "plus")
//                })
//                .frame(width: 100, height:  50, alignment: .center)
//                .background(Color.orange)
//                .foregroundColor(.white)
//                .cornerRadius(20)
//
//                Spacer()
//            }
//            .navigationDestination(isPresented: $CompareSimilar) {
//                MiddlePages.CompareSimilar()
//            }
//        }
//
//    }
//}

struct ComparisonSettings : View {
    @State private var selectedOption = 0
    @State private var selectedOption1 = 0
    @State private var C = ""
    @State private var SeverityRange2 = ""
    @State private var CogAge1 = ""
    @State private var CogAge2 = ""
    @State private var Age = ""
    @State private var City = ""
    @State private var ZipCode = ""

    @State private var CompareSimilar = false
    @State private var showAddCategorySheet = false
    @State private var newCategoryType = ""
    @State private var newCategoryValue = ""
    @State private var categories: [Category] = []

    let options = ["1", "2", "3"]
    let severityOptions = ["Severe", "Needs Improvement", "Typical", "Above Typical"]

    var body: some View {
        NavigationStack {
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
                    Text("Radar Plot         ")
                    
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
                        Spacer()
                        Picker("Select Option", selection: $selectedOption1) {
                            ForEach(0..<severityOptions.count) { index in
                                Text(severityOptions[index])
                                    .tag(index)
                                    .font(.system(size: 24))
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                        .padding()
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
                        Text("Age")
                            .font(.inria)
                            .padding()
                        TextField("_________", text: $Age)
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
                    
                    ForEach(categories.indices, id: \.self) { index in
                        HStack {
                            Text(categories[index].type)
                                .font(.inria)
                            Spacer()
                            Text(categories[index].value)
                                .font(.inria)
                        }
                    }
                }
                .padding(40)
                Button(action: {
                    showAddCategorySheet = true
                }) {
                    Image(systemName: "plus")
                }
                .frame(width: 100, height: 50, alignment: .center)
                .background(Color.orange)
                .foregroundColor(.white)
                .cornerRadius(20)
                .sheet(isPresented: $showAddCategorySheet) {
                    VStack {
                        Text("Add New Category")
                            .font(.headline)
                            .padding()
                        
                        TextField("Category Type", text: $newCategoryType)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding()
                        
                        TextField("Category Value", text: $newCategoryValue)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding()
                        
                        Button("Add") {
                            let newCategory = Category(type: newCategoryType, value: newCategoryValue)
                            categories.append(newCategory)
                            showAddCategorySheet = false
                        }
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .padding()
                }
                Spacer()
            }
            .navigationDestination(isPresented: $CompareSimilar) {
                MiddlePages.CompareSimilar()
            }
        }
    }
}

#Preview {
    ComparisonSettings()
}
