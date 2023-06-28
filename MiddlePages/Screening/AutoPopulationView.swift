//
//  AutoPopulationView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 5/27/23.
//

import SwiftUI

struct AutoPopulationView: View {
    
    var labelFont: Font {
        return .custom("InriaSans-Regular", size: 24)
    }
    
    @State private var country = ""
    @State private var selectedState = ""

    @State private var selectedAge1 = 1
    @State private var selectedAge2 = 10
    @State private var selectedTotalScore1 = 10
    @State private var selectedTotalScore2 = 25
    
    let ageRange1 = Array(0...79).map { Int($0) }
    let ageRange2 = Array(0...80).map { Int($0) }
    
    let totalScore1 = Array(0...99).map { Int($0) }
    let totalScore2 = Array(0...100).map { Int($0) }

    let screeningNames = ["All", "SLPS2", "CogPsy2", "RSP2", "OTS2", "Bhealth2"]
    let assessments = ["All", "NLL-A", "NLM-A", "NLC-A", "NLE-A", "NLR-A"]
    let interventions = ["All", "NLL-I", "NLM-I", "NLC-I", "NLE-I", "NLR-I"]
    
    @State private var selectedScreeningNames: Set<String> = []
    @State private var selectedAssessments: Set<String> = []
    @State private var selectedInterventions: Set<String> = []
    
    @State private var selectedCountry = ""
    
    
    @State private var worst3CategoriesIsChecked = false
    @State private var worst3CategoriesOrderIsChecked = false
    @State private var worstCategoriesIsChecked = false
    @State private var ageRangeIsChecked = false
    @State private var locationIsChecked = false
    @State private var previousReportIsChecked = false
    @State private var screeningNameIsChecked = false
    @State private var totalScoreIsChecked = false
    @State private var assessmentNameIsChecked = false
    @State private var interventionIsChecked = false
    
    var body: some View {
        VStack(spacing: 10) {
            Text("Auto-Population of Report Verbiage (Optional)")
                .font(.custom("InriaSans-Regular", size: 33)).fontWeight(.semibold)
                .frame(maxWidth: 685, alignment: .leading)
                .padding(.leading, 10)
                .padding(.bottom, 10)
                    
            Text("Find the closest matching previous report by: ")
                .font(.custom("InriaSans-Regular", size: 26))
                .frame(maxWidth: 685, alignment: .leading)
                .padding()
                .padding(.leading, 10)
    
            worstThreeCategories
            
            worstCategories
        
            location
            
            screeningName
            
            assessment
    
        }.padding(.vertical)
         .background(Color("ui-background"))
    }
    func screeningNameSelection(of screeningName: String) {
        if screeningName == "All" {
            if selectedScreeningNames.contains("All") {
                selectedScreeningNames.removeAll()
            } else {
                selectedScreeningNames = Set(screeningNames)
            }
        } else {
            if selectedScreeningNames.contains(screeningName) {
                selectedScreeningNames.remove(screeningName)
                selectedScreeningNames.remove("All")
            } else {
                selectedScreeningNames.insert(screeningName)
            }
        }
    }
    
    func assessmentSelection(of assessment: String) {
        if assessment == "All" {
            if selectedAssessments.contains("All") {
                selectedAssessments.removeAll()
            } else {
                selectedAssessments = Set(assessments)
            }
        } else {
            if selectedAssessments.contains(assessment) {
                selectedAssessments.remove(assessment)
                selectedAssessments.remove("All")
            } else {
                selectedAssessments.insert(assessment)
            }
        }
    }
    
    func interventionSelection(of intervention: String) {
        if intervention == "All" {
            if selectedInterventions.contains("All") {
                selectedInterventions.removeAll()
            } else {
                selectedInterventions = Set(interventions)
            }
        } else {
            if selectedInterventions.contains(intervention) {
                selectedInterventions.remove(intervention)
                selectedInterventions.remove("All")
            } else {
                selectedInterventions.insert(intervention )
            }
        }
    }
    
}

extension AutoPopulationView {
    var worstThreeCategories: some View {
        HStack {
            ScreeningCheckBoxView(isChecked: $worst3CategoriesIsChecked)
                .padding(.leading, 30)
            Text("Worst 3 categories")
                .font(labelFont)
                .frame(minWidth: 200, alignment: .leading)
                .onTapGesture {
                    withAnimation(.linear(duration: 0.4)){
                        worst3CategoriesIsChecked.toggle()
                    }
                }
            Spacer().frame(maxWidth: 70)
            
            ScreeningCheckBoxView(isChecked: $worst3CategoriesOrderIsChecked)
            Text("Worst 3 categories order")
                .font(labelFont)
                .onTapGesture {
                    worst3CategoriesOrderIsChecked.toggle()
                }
        }.frame(maxWidth: 685, alignment: .leading)
    }
}

extension AutoPopulationView {
    var worstCategories: some View {
        HStack {
            ScreeningCheckBoxView(isChecked: $worstCategoriesIsChecked)
                .padding(.leading, 30)
            Text("Worst categories")
                .font(labelFont)
                .frame(minWidth: 200, alignment: .leading)
                .onTapGesture {
                    worstCategoriesIsChecked.toggle()
                }
            
            Spacer().frame(maxWidth: 70, minHeight: 10)
            
            ScreeningCheckBoxView(isChecked: $ageRangeIsChecked)
            Text("Age range:")
                .font(labelFont)
                .onTapGesture {
                    ageRangeIsChecked.toggle()
                }
            HStack {
                Text("From")
                    .font(.custom("InriaSans-Regular", size: 20))
                
                Picker("Total Score", selection: $selectedAge1) {
                    ForEach(ageRange1, id: \.self) {
                        Text("\($0)")
                    }
                }.frame(height: 110)
                    .pickerStyle(WheelPickerStyle()).frame(width: 53)
                    .onChange(of: selectedAge1) { newValue in
                        if selectedAge2 <= newValue {
                            withAnimation(.linear(duration: 1)) {
                                selectedAge2 = newValue + 1
                            }
                        }
                    }
                Text("To")
                    .font(.custom("InriaSans-Regular", size: 20))
                
                Picker("Age range", selection: $selectedAge2) {
                    ForEach(ageRange2, id: \.self) {
                        Text("\($0)")
                    }
                }
                .frame(height: 110)
                .pickerStyle(WheelPickerStyle()).frame(width: 53)
            }.padding(.leading, 10)
             .padding(.trailing, -60)
             .disabled(!ageRangeIsChecked)
            
        }.frame(maxWidth: 685, alignment: .leading)
    }
}
extension AutoPopulationView {
    var location: some View {
        VStack {
            HStack {
                HStack {
                    ScreeningCheckBoxView(isChecked: $locationIsChecked)
                        .padding(.leading, 30)
                    Text("Location")
                        .font(labelFont)
                        .frame(minWidth: 90, alignment: .leading)
                        .onTapGesture {
                            locationIsChecked.toggle()
                        }
                    
                }
                Spacer().frame(maxWidth: 179, minHeight: 10)
                
                ScreeningCheckBoxView(isChecked: $previousReportIsChecked)
                Text("Previous Report")
                    .font(labelFont)
                    .onTapGesture {
                        previousReportIsChecked.toggle()
                    }
            }.frame(maxWidth: 685, alignment: .leading)
            HStack {
                VStack(alignment: .leading) {
                    if locationIsChecked {
                        HStack {
                            Text("Country:")
                                .font(.custom("InriaSans-Regular", size: 20))
                            Picker("", selection: $country) {
                                Text("Select")
                                    .tag("")
                                ForEach(ScreeningLocation.countries.sorted { $0 < $1 }, id: \.self) { country in
                                    Text(country)
                                        .tag(country)
                                }
                            }.tint(.black)
                        }.padding(.top, 10)
                        HStack {
                            Text("State/Province:")
                                .font(.custom("InriaSans-Regular", size: 20))
                            Group {
                                if country == "Canada" {
                                    Picker("", selection: $selectedState) {
                                        ForEach(ScreeningLocation.CANProvinces.entries, id: \.self) { state in
                                            Text(state.rawValue)
                                                .tag(state.rawValue)
                                        }
                                    }.tint(.black)
                                } else if country == "United Kingdom" {
                                    Picker("", selection: $selectedState) {
                                        ForEach(ScreeningLocation.UKProvinces.entries, id: \.self) { state in
                                            Text(state.rawValue)
                                                .tag(state.rawValue)
                                        }
                                    }.tint(.black)
                                } else if country == "United States" {
                                    Picker("", selection: $selectedState) {
                                        ForEach(ScreeningLocation.USStates.entries, id: \.self) { state in
                                            Text(state.rawValue)
                                                .tag(state.rawValue)
                                        }
                                    }.tint(.black)
                                } else {
                                    Picker("", selection: $selectedState) {
                                        Text("Select")
                                            .tag("")
                                        Text("Other")
                                            .tag("Other")
                                    }.tint(.black)
                                }
                            }
                        }
                    }
                }.padding(.leading, 70)
                  
            }.frame(maxWidth: 700, alignment: .leading)
        }//.frame(maxWidth: 685, alignment: .leading)
    }
}

extension AutoPopulationView {
    var screeningName: some View {
        HStack {
            ScreeningCheckBoxView(isChecked: $screeningNameIsChecked)
                .padding(.leading, 30)
            VStack {
                Menu {
                    ForEach(screeningNames, id: \.self) { screeningName in
                        Button(action: {
                            screeningNameSelection(of: screeningName)
                        }) {
                            Label(screeningName, systemImage: selectedScreeningNames.contains(screeningName) ? "checkmark" : "")
                        }
                    }
                } label: {
                    HStack {
                        Text(selectedScreeningNames.isEmpty ? "Screening Name" : selectedScreeningNames.joined(separator: ", "))
                                .font(labelFont)
                                .foregroundColor(.black)
                                .padding(5)
                        Spacer()
                        Image(systemName: "chevron.down")
                            .foregroundColor(.black)
                            .padding(.trailing, 5)
                    }
                    .frame(width: 215, height: 30, alignment: .leading)
                    .background(Color.white)
                    .cornerRadius(5)
                }
            }.disabled(!screeningNameIsChecked)
        
            Spacer().frame(maxWidth: 55, minHeight: 10)
            
            ScreeningCheckBoxView(isChecked: $totalScoreIsChecked)
            Text("Total Score:")
                .font(labelFont)
                .frame(minWidth: 100)
                .onTapGesture {
                        totalScoreIsChecked.toggle()
                }
            HStack {
                Text("From")
                    .font(.custom("InriaSans-Regular", size: 20))
                   
                Picker("Total Score", selection: $selectedTotalScore1) {
                    ForEach(totalScore1, id: \.self) {
                        Text("\($0)")
                    }
                }.frame(height: 110)
                 .pickerStyle(WheelPickerStyle()).frame(width: 53)
                 .onChange(of: selectedTotalScore1) { newValue in
                     if selectedTotalScore2 <= newValue {
                         withAnimation(.linear(duration: 1)) {
                             selectedTotalScore2 = newValue + 1
                            }
                     }
                 }
                Text("To")
                    .font(.custom("InriaSans-Regular", size: 20))
                   
                Picker("Total score", selection: $selectedTotalScore2) {
                    ForEach(totalScore2, id: \.self) {
                        Text("\($0)")
                        }
                    }
                    .frame(height: 110)
                    .pickerStyle(WheelPickerStyle()).frame(width: 53)
                    .labelsHidden()
                }.disabled(!totalScoreIsChecked)
            }.frame(maxWidth: 685, alignment: .leading)
    }
}

extension AutoPopulationView {
    var assessment: some View {
        HStack {
            ScreeningCheckBoxView(isChecked: $assessmentNameIsChecked)
                .padding(.leading, 30)
            Menu {
                ForEach(assessments, id: \.self) { assessment in
                    Button(action: {
                        assessmentSelection(of: assessment)
                    }) {
                        Label(assessment, systemImage: selectedAssessments.contains(assessment) ? "checkmark" : "")
                    }
                }
            } label: {
                HStack {
                    Text(selectedAssessments.isEmpty ? "Assessments" : selectedAssessments.joined(separator: ", "))
                        .font(labelFont)
                        .foregroundColor(.black)
                        .padding(5)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .foregroundColor(.black)
                        .padding(.trailing, 5)
                }.frame(width:215, height: 30, alignment: .leading)
                .background(Color.white).cornerRadius(5)
            }.disabled(!assessmentNameIsChecked)
            
            Spacer().frame(maxWidth: 55, minHeight: 10)
            
            ScreeningCheckBoxView(isChecked: $interventionIsChecked)
            Menu {
                ForEach(interventions, id: \.self) { intervention in
                    Button(action: {
                            interventionSelection(of: intervention)
                        }) {
                            Label(intervention, systemImage: selectedInterventions.contains(intervention) ? "checkmark" : "")
                        }
                    }
            } label: {
                HStack {
                    Text(selectedInterventions.isEmpty ? "Intervention" : selectedInterventions.joined(separator: ", "))
                        .font(labelFont)
                        .foregroundColor(.black)
                        .padding(5)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .foregroundColor(.black)
                        .padding(.trailing, 5)
                }
                .frame(width:215, height: 30, alignment: .leading)
                .background(Color.white).cornerRadius(5)
            }.disabled(!interventionIsChecked)
        
        }.frame(maxWidth: 685, minHeight: 40,  alignment: .leading)
    }
}

struct AutoPopulationView_Previews: PreviewProvider {
    static var previews: some View {
        AutoPopulationView()
    }
}
