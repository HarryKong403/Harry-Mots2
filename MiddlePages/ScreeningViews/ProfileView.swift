
//  ScreeningProfileView.swift
//  MiddlePages
//
//  Created by yasmin aref on 7/11/23.
//

import SwiftUI

struct ProfileView: View {
    let bundleName: String
    @EnvironmentObject var sessionViewModel: SessionViewModel

//    @StateObject var photoPicker = PhotoPickerViewModel()
    
    @State private var ageFormat = false
    @State private var birthdayFormat = false
    @State private var ageNote = true
    
    @State private var selectedCountry = ""
    @State private var selectedPronoun = 0
    @State private var showingAlert = false
    
    @State private var buttonColor = Color(.systemGray6)
    @State private var buttonFontColor = Color.gray
    let alertText = "Note: \nSome questions require a book, a pencil, and a table. \nPlease tell the child they will sometimes be shown the pictures and other times will not. \nWhen done press 'OK' to start screening."
    @State private var formChecks = ["firstName": true,
                      "lastName": true,
                      "gender": true,
                      "birthday": true,
                      "organization": true,
                      "race": true,
                      "ethnicity": true,
                      "specialistFirstName": true,
                      "specialistLastName": true,
                      "country": true
    ]
    
    // Provide variables access to the CoreData model
    @Environment(\.managedObjectContext) var moc
    
    // Initialize a state to check whether the form has been filled out correctly
    @State private var validScreeningProfile = false
    var body: some View {
        VStack {
            progressBar
           
                Text("CREATE PROFILE")
                .font(.inriaBold)
               // .foregroundColor(Color("AccentColor"))
                .frame(maxWidth: .infinity)
                .padding(.top, 30)
            
            indicatesrRequiredField
           
//            EditorScreen(element: "observationImpressionComments", text: sessionViewModel.observationImpressionText)
                        
            Form {
                backgroundInfo
                
                parentInfo
                
                // Push data to CoreData once the button is clicked and form is validated
                
                continueButton
            }
            .themed("Screening Profile")
            .toolbar {
                Button("Next Page") {
                   formValidate()
                  
                }
                .padding(5)
                .background(buttonColor)
                .foregroundColor(buttonFontColor)
                .cornerRadius(8)
                .padding(5)
                .frame(maxWidth: .infinity)
                .alert(alertText, isPresented: $showingAlert) {
                    Button("OK", role: .cancel) {
                        validScreeningProfile = true
                        sessionViewModel.loadData(bundleName: self.bundleName)
                    }
                }
            }
            
            NavigationLink(destination: FinalProfileView(bundleName: self.bundleName).environmentObject(sessionViewModel), tag: SessionViewModel.ScreeningSection.main, selection: $sessionViewModel.section) {
                            EmptyView()
                        }
                    }
                    .background(Color.gradientBackground.ignoresSafeArea())
                    .onAppear {
                        self.sessionViewModel.section = .meta;
                    }
                }
    
    func buttonValidate() {
        var formCheckCounter = 0
        
        for check in formChecks {
            if check.value == true {
                formCheckCounter += 1
            }
        }
                
        if (formCheckCounter >= formChecks.count) {
            validScreeningProfile = true
            buttonColor = Color.green
            buttonFontColor = Color.white
        } else {
            validScreeningProfile = false
            buttonColor = Color(.systemGray6)
            buttonFontColor = Color.gray
        }
    }
    
    // Check that the form was filled out correctly
    func formValidate() {
        let childProfile = Child_Profile(context: moc)
                                            
        if validScreeningProfile == true {
            showingAlert = true
            
            childProfile.firstName = sessionViewModel.profile.firstName
            childProfile.preferredName = sessionViewModel.profile.preferredName
            childProfile.middleName = sessionViewModel.profile.middleName
            childProfile.lastName = sessionViewModel.profile.lastName
            childProfile.pronouns = sessionViewModel.profile.pronouns.rawValue
            childProfile.gender = sessionViewModel.profile.gender.rawValue
            childProfile.birthday = sessionViewModel.profile.birthday
            childProfile.age = Int16(sessionViewModel.profile.age)
            childProfile.organization = sessionViewModel.profile.organization
            childProfile.grade = sessionViewModel.profile.grade.rawValue
            childProfile.race = sessionViewModel.profile.race1.rawValue
            childProfile.ethnicity = sessionViewModel.profile.ethnicity1.rawValue
            childProfile.languages = sessionViewModel.profile.nativeLanguages.rawValue
            childProfile.specialistFirstName = sessionViewModel.profile.specialistFirstName
            childProfile.specialistLastName = sessionViewModel.profile.specialistLastName
            childProfile.teacherPCPFirstName = sessionViewModel.profile.teacher_pcpFirstName
            childProfile.teacherPCPLastName = sessionViewModel.profile.teacher_pcpLastName
            childProfile.country = sessionViewModel.profile.screeningLocationCountry
            childProfile.state = sessionViewModel.profile.screeningLocationState
            childProfile.city = sessionViewModel.profile.screeningLocationCity
            childProfile.examDate = sessionViewModel.profile.date
            childProfile.visionTestDate = sessionViewModel.profile.visionTestDate
            childProfile.visionTestPassed = sessionViewModel.profile.visionTestResult.rawValue
            childProfile.hearingTestDate = sessionViewModel.profile.hearingTestDate
            childProfile.hearingTestPassed = sessionViewModel.profile.hearingTestResult.rawValue
            childProfile.profilePicture = sessionViewModel.profile.profilePicture.jpegData(compressionQuality: 0.8)
            try? moc.save()
        }
    }
    
    }


// COMPONENTS

extension ProfileView{
    var progressBar: some View{
        HStack{
            VStack{
                Text("Screening Configuration")
                    .font(.inriaSmall)
                    .foregroundColor(Color.gray)
                LinearGradient(colors: [.gray, .gray], startPoint: .leading, endPoint: .trailing)
                    .frame(width: 200,height: 10)
                    .cornerRadius(20)
            }
            
            VStack{
                Text("Background Information")
                    .font(.inriaSmall)
                    .bold()
                    .foregroundColor(.green)

                LinearGradient(colors: [.green, .green], startPoint: .leading, endPoint: .trailing)
                    .frame(width: 200,height: 10)
                    .cornerRadius(20)
            }
            VStack{
                Text("Screening Enviroment")
                    .foregroundColor(.gray)
                    .font(.inriaSmall)

                LinearGradient(colors: [.gray, .gray], startPoint: .leading, endPoint: .trailing)
                    .frame(width: 200,height: 10)
                    .cornerRadius(20)
            }
        }
    }
}

extension ProfileView{
    var indicatesrRequiredField: some View{
        HStack{
            Section(header: Text("Indicates required field")
                .font(.inriaSmall)
                .foregroundColor(.gray)
               
            ){}
            
            Text("*")
                .foregroundColor(.accentColor)
                .font(.title)
                .multilineTextAlignment(.leading)
        }
    }
}

extension ProfileView{
    var backgroundInfo: some View {
        Section(header: Text("Background Information")) {
            
            Group {
                HStack {
                    Text("First Name")
                    Text("*")
                        .foregroundColor(.accentColor)
                    TextField("First Name", text: $sessionViewModel.profile.firstName)
                        .multilineTextAlignment(TextAlignment.trailing)
                        .onChange(of: sessionViewModel.profile.firstName) { newValue in
                            if !sessionViewModel.profile.firstName.isEmpty {
                                formChecks["firstName"] = true
                            } else {
                                formChecks["firstName"] = false
                            }
                            buttonValidate()
                        }
                }
                
                HStack {
                    Text("Preferred Name")
                    TextField("Preferred Name", text: $sessionViewModel.profile.preferredName)
                        .multilineTextAlignment(TextAlignment.trailing)
                }
                
                HStack {
                    Text("Middle Name")
                    TextField("Middle Name", text: $sessionViewModel.profile.middleName)
                        .multilineTextAlignment(TextAlignment.trailing)
                }
                
                HStack {
                    Text("Last Name")
                    Text("*")
                        .foregroundColor(.accentColor)
                    TextField("Last Name", text: $sessionViewModel.profile.lastName)
                        .multilineTextAlignment(TextAlignment.trailing)
                        .onChange(of: sessionViewModel.profile.lastName) { newValue in
                            if !sessionViewModel.profile.lastName.isEmpty {
                                formChecks["lastName"] = true
                            } else {
                                formChecks["lastName"] = false
                            }
                            buttonValidate()
                        }
                }
                
                HStack {
                    Text("Custom ID")
                    TextField("CustomID", text: $sessionViewModel.profile.customId)
                }
            }
            
            Group {
                Picker("Gender Pronouns", selection: $sessionViewModel.profile.pronouns) {
                    ForEach(ScreeningProfile.Pronouns.entries, id: \.self) { pronoun in
                        Text(pronoun.rawValue)
                            .tag(pronoun.rawValue)
                    }
                }
                
                HStack {
                    Text("Gender")
                    Text("*")
                        .foregroundColor(.accentColor)
                    Picker("", selection: $sessionViewModel.profile.gender) {
                        ForEach(ScreeningProfile.Gender.entries, id: \.self) { gender in
                            Text(gender.rawValue)
                                .tag(gender.rawValue)
                        }
                    }
                    .onChange(of: sessionViewModel.profile.gender) { newValue in
                        if sessionViewModel.profile.gender.rawValue != "Other" {
                            formChecks["gender"] = true
                        } else {
                            formChecks["gender"] = false
                        }
                        buttonValidate()
                    }
                }
            }
            
            Group {
                HStack {
                    Text("Birthday")
                    Text("*")
                        .foregroundColor(.accentColor)
                    Spacer()
                    if ageNote == false {
                        Text("Note: Birthday is auto-generated based on the selected Age below.")
                            .font(.body)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    DatePicker("", selection: $sessionViewModel.profile.birthday, displayedComponents: .date)
                        .onChange(of: sessionViewModel.profile.birthday) { newValue in
                            birthdayFormat = true
                            if ageFormat == false && birthdayFormat == true {
                                ageNote = true
                                sessionViewModel.profile.age = Calendar.current.dateComponents([.year], from: sessionViewModel.profile.birthday, to: Date()).year ?? Int(Float(0))
                            } else {
                                ageFormat = false
                                birthdayFormat = false
                            }
                            
                            if sessionViewModel.profile.birthday <= Date.now {
                                formChecks["birthday"] = true
                            } else {
                                formChecks["birthday"] = false
                            }
                            buttonValidate()
                        }
                }
                
                
                HStack {
                    Text("Age")
                    Text("*")
                        .foregroundColor(.accentColor)
                    Spacer()
                    if ageNote == true {
                        Text("Note: Age is auto-calculated based on the birthday selected above.")
                            .font(.inriaSmall)
                            .foregroundColor(.gray)
                            
                    }
                    
                    Spacer()
                    Picker("Age", selection: $sessionViewModel.profile.age) {
                        ForEach(0 ... 100, id: \.self) { number in
                            Text("\(number)")
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(width: 150, height: 100)
                    .clipped()
                    .onChange(of: sessionViewModel.profile.age) { newValue in
                        ageFormat = true
                        if ageFormat == true && birthdayFormat == false {
                            ageNote = false
                            sessionViewModel.profile.birthday = Calendar.current.date(byAdding: .year, value: -Int(sessionViewModel.profile.age), to: Date()) ?? Date.now
                        } else {
                            ageFormat = false
                            birthdayFormat = false
                        }
                    }
                }
            }
            
            Group {
                HStack {
                    Text("School/Organization")
                    Text("*")
                        .foregroundColor(.accentColor)
                    TextField("School/Organization", text: $sessionViewModel.profile.organization)
                        .multilineTextAlignment(TextAlignment.trailing)
                        .onChange(of: sessionViewModel.profile.organization) { newValue in
                            if !sessionViewModel.profile.organization.isEmpty {
                                formChecks["organization"] = true
                            } else {
                                formChecks["organization"] = false
                            }
                            buttonValidate()
                        }
                }
                    
                HStack {
                    Text("Program")
                    TextField("Program", text: $sessionViewModel.profile.program)
                        .multilineTextAlignment(TextAlignment.trailing)
                }
                
                HStack {
                    Text("Program Type")
                    TextField("Program Type", text: $sessionViewModel.profile.programType)
                        .multilineTextAlignment(TextAlignment.trailing)
                }
                
                HStack {
                    Text("Address")
                    TextField("Address", text: $sessionViewModel.profile.address)
                        .multilineTextAlignment(TextAlignment.trailing)
                }
            }
            
            Picker("Grade", selection: $sessionViewModel.profile.grade) {
                ForEach(ScreeningProfile.Grade.entries, id: \.self) { grade in
                    Text(grade.rawValue)
                        .tag(grade.rawValue)
                }
            }
            
            Group {
                HStack {
                    Text("Race(s)")
                    Text("*")
                        .foregroundColor(.accentColor)
                    
                    Spacer()
                    
                    Text("Note: Select all that apply")
                        .font(.inriaSmall)
                        .foregroundColor(.gray)
                    
                    HStack {
                        Picker("", selection: $sessionViewModel.profile.race1) {
                            ForEach(ScreeningProfile.Race.entries, id: \.self) { race in
                                Text(race.rawValue)
                                    .tag(race.rawValue)
                            }
                        }
                        .onChange(of: sessionViewModel.profile.race1) { newValue in
                            if !sessionViewModel.profile.race1.rawValue.isEmpty {
                                formChecks["race"] = true
                            } else {
                                formChecks["race"] = false
                            }
                            buttonValidate()
                        }
                        
                        Picker("", selection: $sessionViewModel.profile.race2) {
                            ForEach(ScreeningProfile.Race.entries, id: \.self) { race in
                                Text(race.rawValue)
                                    .tag(race.rawValue)
                            }
                        }
                        
                        Picker("", selection: $sessionViewModel.profile.race3) {
                            ForEach(ScreeningProfile.Race.entries, id: \.self) { race in
                                Text(race.rawValue)
                                    .tag(race.rawValue)
                            }
                        }
                    }
                    .frame(maxWidth: 500)
                    
                }
                
                
                HStack {
                    Text("Ethnic(ity/ities)")
                    Text("*")
                        .foregroundColor(.accentColor)
                    
                    Spacer()
                    
                    Text("Note: Select all that apply")
                        .font(.inriaSmall)
                        .foregroundColor(.gray)
                    
                    HStack {
                        Picker("", selection: $sessionViewModel.profile.ethnicity1) {
                            ForEach(ScreeningProfile.Ethnicity.entries, id: \.self) { ethnicity in
                                Text(ethnicity.rawValue)
                                    .tag(ethnicity.rawValue)
                            }
                        }
                        .onChange(of: sessionViewModel.profile.ethnicity1) { newValue in
                            if !sessionViewModel.profile.ethnicity1.rawValue.isEmpty {
                                formChecks["ethnicity"] = true
                            } else {
                                formChecks["ethnicity"] = false
                            }
                            buttonValidate()
                        }
                        
                        Picker("", selection: $sessionViewModel.profile.ethnicity2) {
                            ForEach(ScreeningProfile.Ethnicity.entries, id: \.self) { ethnicity in
                                Text(ethnicity.rawValue)
                                    .tag(ethnicity.rawValue)
                            }
                        }
                        
                        Picker("", selection: $sessionViewModel.profile.ethnicity3) {
                            ForEach(ScreeningProfile.Ethnicity.entries, id: \.self) { ethnicity in
                                Text(ethnicity.rawValue)
                                    .tag(ethnicity.rawValue)
                            }
                        }
                    }
                    .frame(maxWidth: 500)
                }
                
                HStack {
                    Text("Native Language(s)")
                    
                    Picker("", selection: $sessionViewModel.profile.nativeLanguages) {
                        ForEach(ScreeningProfile.Language.entries, id: \.self) { language in
                            Text(language.rawValue)
                                .tag(language.rawValue)
                        }
                    }
                }
                HStack {
                    Text("Upload/Take a picture of child ")
                    Spacer()
                    PhotoPickerView()
                        .environmentObject(sessionViewModel)
                }
                
                HStack {
                    Text("Screening plan consent sign date")
                    DatePicker("", selection: $sessionViewModel.profile.consentSignDate, displayedComponents: .date)
                }
            }
        }
    }
}

extension ProfileView {
    var parentInfo: some View {
        Section(header: Text("Parent/Guardian Information")) {
            Group {
                HStack {
                    Text("Parent/Guardian 1 First Name")
                    TextField("Parent/Guardian 1 First Name", text: $sessionViewModel.profile.parentGuardian1FirstName)
                        .multilineTextAlignment(TextAlignment.trailing)
                }

                HStack {
                    Text("Parent/Guardian 1 Last Name")
                    TextField("Parent/Guardian 1 Last Name", text: $sessionViewModel.profile.parentGuardian1LastName)
                        .multilineTextAlignment(TextAlignment.trailing)
                }

                HStack {
                    Text("Parent/Guardian 1 Phone Number")
                    TextField("Parent/Guardian 1 Phone Number", text: $sessionViewModel.profile.parentGuardian1PhoneNumber)
                        .multilineTextAlignment(TextAlignment.trailing)
                }

                HStack {
                    Text("Parent/Guardian 2 First Name")
                    TextField("Parent/Guardian 2 First Name", text: $sessionViewModel.profile.parentGuardian2FirstName)
                        .multilineTextAlignment(TextAlignment.trailing)
                }

                HStack {
                    Text("Parent/Guardian 2 Last Name")
                    TextField("Parent/Guardian 2 Last Name", text: $sessionViewModel.profile.parentGuardian2LastName)
                        .multilineTextAlignment(TextAlignment.trailing)
                }

                HStack {
                    Text("Parent/Guardian 2 Phone Number")
                    TextField("Parent/Guardian 2 Phone Number", text: $sessionViewModel.profile.parentGuardian2PhoneNumber)
                        .multilineTextAlignment(TextAlignment.trailing)
                }
            }
        }
    }
}

extension ProfileView {
    var continueButton: some View {
        Button("Continue") {
            formValidate()
        }
        .listRowBackground(Color.clear)
        .padding()
        .background(Color("AccentColor"))
        .foregroundColor(.white)
        .font(.inria)
        .bold()
        .cornerRadius(20)
        .padding(.top, -10)
        .frame(maxWidth: .infinity)
        .alert(alertText, isPresented: $showingAlert) {
            Button("OK", role: .cancel) {
                sessionViewModel.loadData(bundleName: self.bundleName)
            }
        }
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView(bundleName: "modular")
            .environmentObject(SessionViewModel())
            .onAppear {
               theme()
            }
    }

    }
