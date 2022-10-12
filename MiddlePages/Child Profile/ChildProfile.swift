//
//  ChildProfile.swift
//  Register_SwiftUI
//
//  Created by belal medhat on 04/10/2021.
//

import SwiftUI
import Foundation

struct ChildProfile: View {
    // Added for integration with middle pages
    @Environment(\.rootPresentationMode) private var rootPresentationMode: Binding<RootPresentationMode>
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>

    @Binding var show: Bool
    @EnvironmentObject var recentScreenings: RecentScreenings
    var ageLimitImage: String
    var timeLimitImage: String
    var hasbeenAdded = false
    var mode: EditMode
    @ObservedObject var profileData: ChildProfileViewModel
    
    @State var showQuestions = false
    
    var disabled : Bool {
        if self.profileData.screeningStarted {
            //            print("edit mode: {}", self.editMode?.wrappedValue)
            return self.mode == EditMode.inactive
        } else {
            return false
        }
    }
    
    init(ageLimitImage: String, timeLimitImage: String, show: Binding<Bool>, screeningAdded: Bool, profileData: ChildProfileViewModel?, mode: EditMode) {
        self.ageLimitImage = ageLimitImage
        self.timeLimitImage = timeLimitImage
        self._show = show
        self.hasbeenAdded = screeningAdded
        if profileData == nil {
            self.profileData = ChildProfileViewModel()
        } else {
            self.profileData = profileData!
        }
        self.mode = mode
        self.profileData.ageImage = ageLimitImage
        self.profileData.timeLimitImage = timeLimitImage
        //        _childFirstName = State(initialValue: screening?.firstName ?? "")
    }
    
    @State private var previewIndex = 0
    @State private var showScreenDate = false
    @State private var showBirthDate = false
    @State private var showVisionTest = false
    @State private var showHearingTest = false
    
    //    @State var selectedAge = 0 {
    //        didSet {
    //            simpleAgeCalculator(ageSelected: oldValue)
    //        }
    //    }
    @State var selectedAge = 0
    
    //show alert for back button
    @State private var showBackButtonAlert = false
    
    let ethnicity = [
        "",
        "European",
        
        "Middle Eastern - Western Asian",
        "Middle Eastern - North African",
        "Middle Eastern",
        
        "African",
        "African - South African",
        
        "Native American",
        
        "Alaska Native",
        
        "Asian - East Asian",
        "Asian - South Asian",
        "Asian - Southeast Asian",
        "Asian - Central Asian",
        "Asian - Indian subcontinent",
        
        "Native Hawaiians",
        "Other Pacific Islander",
        
        "Roma",
        "Aborigine",
        "Hispanic",
        "Mestizos",
        "Métis",
        "Louisiana Creole people",
        "Mulatto",
        "Belizean",
        "Puerto Rican",
        "Melungeon",
        "Multiracial",
        
        "Other"
    ]
    let languages = [
        "",
        "English",
        "Spanish",
        "French",
        "German",
        "Chinese - Standard Mandarin",
        "Chinese - Cantonese",
        "Chinese - Taiwanese",
        "Chinese - Taishanese",
        "Tagalog",
        "Vietnamese",
        "Italian",
        "Arabic",
        "Cherokee",
        "Dutch",
        "Finnish",
        "Russian",
        "Hebrew",
        "Ilocano",
        "Malayalam",
        "Kannada",
        "Tamil",
        "Telugu",
        "Gujarati",
        "Hindi",
        "Urdu",
        "Bengali",
        "Punjabi",
        "Marathi",
        "Irish",
        "Khmer (Cambodian)",
        "Polish",
        "Portuguese",
        "Swedish",
        "Welsh",
        "Yiddish",
        "Nepali",
        "Turkish",
        "Norwegian",
        "Danish",
        "Ukrainian",
        "Hungarian",
        "Romanian",
        "Czech",
        "Lithuanian",
        "Bulgarian",
        "Estonian",
        "Korean",
        "Japanese",
        "Other",
        "Persian",
        "Greek",
        "Serbo-Croatian",
        "Armenian",
        "Hmong",
        "Navajo",
        "Thai",
        "Laotian",
    ]
    
    let genders = [
        "",
        "Female",
        "Male",
        "Intersex",
        "Transexual",
        "Non-conforming",
        "Other"
    ]
    
    let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.dateFormat = "dd MMM yyyy"
        return formatter
    }()
    var body: some View {
    
            Form {
                
                //start of group1
                Group{
                    Section(header: Text("CHILD'S PROFILE")) {
                        HStack(){
                            Text("Screening Date")
                            Spacer()
                            Text("\(profileData.Screendate,formatter: dateFormatter)").onTapGesture {
                                withAnimation {
                                    self.showScreenDate.toggle()
                                }
                            }.foregroundColor(Color.blue)
                            
                            if showScreenDate == true {
                                
                                // add datepicker here
                                DatePicker("Enter child's birthday", selection: $profileData.Screendate,in:...Date(),displayedComponents: .date)
                                    .datePickerStyle(GraphicalDatePickerStyle())
                            }
                        }
                        TextFieldsView(fieldName: $profileData.childFirstName, fieldPlaceHolder: "Child's First Name", fieldLeftHolder: "Child's First Name")
                        TextFieldsView(fieldName: $profileData.childMiddleName, fieldPlaceHolder: "Child's Middle Name", fieldLeftHolder: "Child's Middle Name")
                        TextFieldsView(fieldName: $profileData.childlastName, fieldPlaceHolder: "Child's Last Name", fieldLeftHolder: "Child's Last Name")
                        //                ChildGenderField(fieldLeftHolder: "Childs Gender", firstChoose: $profileData.childGender)
                        Picker(selection: $profileData.childGender, label: Text("Choose the Child's Gender")) {
                            ForEach(0 ..< genders.count) {
                                Text("\(self.genders[$0])")
                                
                            }
                        }
                        HStack(){
                            Text("Child's Birthday")
                            Spacer()
                            Text("\(profileData.Birthdate,formatter: dateFormatter)").onTapGesture {
                                withAnimation {
                                    self.showBirthDate.toggle()
                                    ageCalculator(birthDate: profileData.Birthdate)
                                    
                                }
                            }.foregroundColor(Color.blue)
                        }
                        if showBirthDate == true {
                            
                            // add datepicker here
                            DatePicker("Enter your birthday", selection: $profileData.Birthdate,in:...Date(),displayedComponents: .date)
                            .datePickerStyle(GraphicalDatePickerStyle())}
               // }// end of group1
                
                    //start of group 2
                    Group{
                        Picker(selection: self.$selectedAge, label: Text("Choose the Child's Age")) {
                            ForEach(0..<11) {
                                if $0 == 0 {
                                    Text("")
                                } else {
                                    Text("\($0)")
                                }
                            }
                        }.onChange(of: selectedAge) { _ in
                            simpleAgeCalculator(ageSelected: selectedAge)
                        }
                        
                        Picker(selection: $profileData.selectedLanguage, label: Text("Choose the Child's Native Language")) {
                            ForEach(0 ..< languages.count) {
                                Text("\(self.languages[$0])")
                                
                            }
                            
                            
                        }
                        
                        
                        
                        Picker(selection: $profileData.selectedEthnicity, label: Text("Choose the Child's Ethnicity")) {
                            ForEach(0 ..< ethnicity.count) {
                                Text("\(self.ethnicity[$0])")
                                
                            }
                            
                        }
                    }// end of group 2
                    
                    //start of group 3
                    Group{
                        TextFieldsView(fieldName: $profileData.primaryFname, fieldPlaceHolder: "Primary Care Physician / Teacher First Name", fieldLeftHolder: "Primary Care Physician / Teacher First Name").minimumScaleFactor(0.1)
                        TextFieldsView(fieldName: $profileData.primaryLname, fieldPlaceHolder: "Primary Care Physician / Teacher Last Name", fieldLeftHolder: "Primary Care Physician / Teacher Last Name").minimumScaleFactor(0.1)
                        TextFieldsView(fieldName: $profileData.primaryEmailid, fieldPlaceHolder: "Primary Care Physician / Teacher Email ID", fieldLeftHolder: "Primary Care Physician / Teacher Email ID").minimumScaleFactor(0.1)
                        TextFieldsView(fieldName: $profileData.caretaker1Fname, fieldPlaceHolder: "Parent 1 / Caretaker 1 First Name", fieldLeftHolder: "Parent 1 / Caretaker 1 First Name").minimumScaleFactor(0.1)
                        TextFieldsView(fieldName: $profileData.caretaker1Lname, fieldPlaceHolder: "Parent 1 / Caretaker 1 Last Name", fieldLeftHolder: "Parent 1 / Caretaker 1 Last Name").minimumScaleFactor(0.1)
                        TextFieldsView(fieldName: $profileData.caretaker1Emailid, fieldPlaceHolder: "Parent 1 / Caretaker 1 Email ID", fieldLeftHolder: "Parent 1 / Caretaker 1 Email ID").minimumScaleFactor(0.1)
                        TextFieldsView(fieldName: $profileData.caretaker2Fname, fieldPlaceHolder: "Parent 2 / Caretaker 2 First Name", fieldLeftHolder: "Parent 2 / Caretaker 2 First Name").minimumScaleFactor(0.1)
                        TextFieldsView(fieldName: $profileData.caretaker2Lname, fieldPlaceHolder: "Parent 2 / Caretaker 2 Last Name", fieldLeftHolder: "Parent 2 / Caretaker 2 Last Name").minimumScaleFactor(0.1)
                        TextFieldsView(fieldName: $profileData.caretaker2Emailid, fieldPlaceHolder: "Parent 2 / Caretaker 2 Email ID", fieldLeftHolder: "Parent 2 / Caretaker 2 Email ID").minimumScaleFactor(0.1)
                        
                    }// end of group 3
                    
                    
                }// end of section "Child's Profile"
                    .disabled(self.disabled)
                } //end of group 1
                //start of group 4
                Group{
                    Section(header: Text("TEST ENVIREONMENT")) {
                        TextFieldsView(fieldName: $profileData.specialistFname, fieldPlaceHolder: "Specialist's First Name", fieldLeftHolder: "Specialist's First Name")
                        TextFieldsView(fieldName: $profileData.specialistLname, fieldPlaceHolder: "Specialist's Last Name", fieldLeftHolder: "Specialist's Last Name")
                        TextFieldsView(fieldName: $profileData.screenLocations, fieldPlaceHolder: "Screening Location", fieldLeftHolder: "Screeing Location")
                        TextFieldsView(fieldName: $profileData.GroupName, fieldPlaceHolder: "Group Name", fieldLeftHolder: "Group Name")
                        
                        
                    }//end of section "Test Environment"
                    .disabled(self.disabled)
                }//end of group 4
                //start of group5
                Group{
                    Section(header: Text("RELATED TESTS")) {
                        HStack(){
                            Text("Vision Test Date")
                            Spacer()
                            Text("\(profileData.Visiondate,formatter: dateFormatter)").onTapGesture {
                                withAnimation {
                                    self.showVisionTest.toggle()
                                }
                            }.foregroundColor(Color.blue)
                        }
                        if showVisionTest == true {
                            // add datepicker here
                            DatePicker("Choose Vision Test Date", selection: $profileData.Visiondate,in:...Date(),displayedComponents: .date)
                                .datePickerStyle(GraphicalDatePickerStyle())
                            
                        }
                        FailPassSubview(fieldLeftHolder: "Vision Test Passed", firstChoose: $profileData.visionPassFail)
                        
                        HStack(){
                            Text("Hearing Test Date")
                            Spacer()
                            Text("\(profileData.Heardate,formatter: dateFormatter)").onTapGesture {
                                withAnimation {
                                    self.showHearingTest.toggle()
                                }
                            }.foregroundColor(Color.blue)
                        }
                        if showHearingTest == true {
                            // add datepicker here
                            DatePicker("Choose Hearing Test Date", selection: $profileData.Heardate,in:...Date(),displayedComponents: .date)
                                .datePickerStyle(GraphicalDatePickerStyle())
                            
                        }
                        
                        
                        FailPassSubview(fieldLeftHolder: "Hearing Test Passed", firstChoose: $profileData.hearingPassFail)
                        
                    }// end of section "Related Tests"
                    .disabled(self.disabled)
                    
                }//end of group 5
                
                NavigationLink(destination:  QuestionView(audioRecorder: AudioRecorder(), profileData: profileData), isActive: self.$showQuestions) {
                        EmptyView()
                    }
                    .isDetailLink(false)
                
                
                
                
            }// end of form
            .navigationTitle("Child Profile").navigationViewStyle(StackNavigationViewStyle())
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                       /* if !hasbeenAdded {
                            recentScreenings.createNewScreening(profileData: profileData)
                        }
                        
                        // Came directly from RecentScreeningView
                        if self.rootPresentationMode.wrappedValue == false {
                            // Make RecentScreeningsView update to reflect any changes to the profile page by changing recentScreenings
                            recentScreenings.validateChildScreenings()
                            recentScreenings.curProfile = profileData
                            
                            self.presentationMode.wrappedValue.dismiss()
                        } else {
                            // Came from SelectCategoriesView
                            self.rootPresentationMode.wrappedValue.dismiss()
                        }
                        */
                        self.showBackButtonAlert = true
                        
                    } label : {
                        Text("Back")
                    }
                    .alert(isPresented : $showBackButtonAlert){
                        Alert(title: Text("Do you want to save the Child Profile?")
                              , primaryButton: .destructive(Text("Save")){
                            if !hasbeenAdded {
                                 recentScreenings.createNewScreening(profileData: profileData)
                             }
                             
                             // Came directly from RecentScreeningView
                             if self.rootPresentationMode.wrappedValue == false {
                                 // Make RecentScreeningsView update to reflect any changes to the profile page by changing recentScreenings
                                 recentScreenings.validateChildScreenings()
                                 recentScreenings.curProfile = profileData
                                 
                                 self.presentationMode.wrappedValue.dismiss()
                             } else {
                                 // Came from SelectCategoriesView
                                 self.rootPresentationMode.wrappedValue.dismiss()
                             }
                        }//end of primary button "Save"
                              , secondaryButton: .destructive(Text("Discard")){
                            // Came directly from RecentScreeningView
                            if self.rootPresentationMode.wrappedValue == false {
                                
                                self.presentationMode.wrappedValue.dismiss()
                            } else {
                                // Came from SelectCategoriesView
                                self.rootPresentationMode.wrappedValue.dismiss()
                            }
                        }// end of secondary button "discard"
                           
                       )
                    }// end of alert
                }// end of toolbar item leading
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        if !hasbeenAdded {
                            recentScreenings.createNewScreening(profileData: profileData)
                        }
                        
                        profileData.screeningStarted = true
                        self.showQuestions = true
                        //model.timerStart()
                        
                    } label: {
                        hasbeenAdded ? Text("Continue Screening") : Text("Start")
                    }
                }// end of toolbar item trailing
                
            }// end of toolbar
    }// end of body
    
    func simpleAgeCalculator(ageSelected: Int) {
        var s = "\(ageSelected)"
        if ageSelected != 1 {
            s += " Yrs and "
        } else {
            s += " Yr and "
        }
        
        s += "0 mon"
        profileData.ageInterval = s
        profileData.selectedAge = self.selectedAge
        if let date = Calendar.current.date(byAdding: .year, value: -ageSelected, to: Date()) {
            profileData.Birthdate = date
        }
    }
    
    func ageCalculator(birthDate:Date){
        if birthDate != Date(){
            let diffs = Calendar.current.dateComponents([.year, .month, .day], from: profileData.Birthdate, to: Date())
            guard diffs.year == nil else {
                profileData.selectedAge = diffs.year!
                self.selectedAge = diffs.year!
                
                var s = "\(diffs.year!)"
                if diffs.year! != 1 {
                    s += " Yrs and "
                } else {
                    s += " Yr and "
                }
                
                s += "\(diffs.month!) mon"
                profileData.ageInterval = s
                return
            }
            
        }
    }
} // end of view

//struct ChildProfile_Previews: PreviewProvider {
//    static var previews: some View {
//        ChildProfile()
//    }
//}
