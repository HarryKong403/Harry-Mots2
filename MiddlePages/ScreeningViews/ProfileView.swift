
//  ScreeningProfileView.swift
//  MiddlePages
//
//  Created by yasmin aref on 7/11/23.
//

import SwiftUI

struct ScreeningProfileView: View {
    let bundleName: String
    @StateObject var session: SessionModel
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
           
            Form {
               backgroundInfo
                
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
                        session.loadData(bundleName: self.bundleName)
                    }
                }
            }
            
            NavigationLink(destination: FinalProfileView(bundleName: self.bundleName, session: session), tag: SessionModel.ScreeningSection.main, selection: $session.section) {
                            EmptyView()
                        }
                    }
                    .background(Color.gradientBackground.ignoresSafeArea())
                    .onAppear {
                        self.session.section = .meta;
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
            
            childProfile.firstName = session.profile.firstName
            childProfile.preferredName = session.profile.preferredName
            childProfile.middleName = session.profile.middleName
            childProfile.lastName = session.profile.lastName
            childProfile.pronouns = session.profile.pronouns.rawValue
            childProfile.gender = session.profile.gender.rawValue
            childProfile.birthday = session.profile.birthday
            childProfile.age = Int16(session.profile.age)
            childProfile.organization = session.profile.organization
            childProfile.grade = session.profile.grade.rawValue
            childProfile.race = session.profile.race1.rawValue
            childProfile.ethnicity = session.profile.ethnicity1.rawValue
            childProfile.languages = session.profile.nativeLanguages.rawValue
            childProfile.specialistFirstName = session.profile.specialistFirstName
            childProfile.specialistLastName = session.profile.specialistLastName
            childProfile.teacherPCPFirstName = session.profile.teacher_pcpFirstName
            childProfile.teacherPCPLastName = session.profile.teacher_pcpLastName
            childProfile.country = session.profile.screeningLocationCountry
            childProfile.state = session.profile.screeningLocationState
            childProfile.city = session.profile.screeningLocationCity
            childProfile.examDate = session.profile.date
            childProfile.visionTestDate = session.profile.visionTestDate
            childProfile.visionTestPassed = session.profile.visionTestResult.rawValue
            childProfile.hearingTestDate = session.profile.hearingTestDate
            childProfile.hearingTestPassed = session.profile.hearingTestResult.rawValue
            childProfile.profilePicture = session.profile.profilePicture.jpegData(compressionQuality: 0.8)
            try? moc.save()
        }
    }
    
    }


// COMPONENTS

extension ScreeningProfileView{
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

extension ScreeningProfileView{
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

extension ScreeningProfileView{
    var backgroundInfo: some View{
        Section(header: Text("Background Information")) {
            
            Group {
                HStack {
                    Text("First Name")
                    Text("*")
                        .foregroundColor(.accentColor)
                    TextField("First Name", text: $session.profile.firstName)
                        .multilineTextAlignment(TextAlignment.trailing)
                        .onChange(of: session.profile.firstName) { newValue in
                            if !session.profile.firstName.isEmpty {
                                formChecks["firstName"] = true
                            } else {
                                formChecks["firstName"] = false
                            }
                            buttonValidate()
                        }
                }
                
                HStack {
                    Text("Preferred Name")
                    TextField("Preferred Name", text: $session.profile.preferredName)
                        .multilineTextAlignment(TextAlignment.trailing)
                }
                
                HStack {
                    Text("Middle Name")
                    TextField("Middle Name", text: $session.profile.middleName)
                        .multilineTextAlignment(TextAlignment.trailing)
                }
                
                HStack {
                    Text("Last Name")
                    Text("*")
                        .foregroundColor(.accentColor)
                    TextField("Last Name", text: $session.profile.lastName)
                        .multilineTextAlignment(TextAlignment.trailing)
                        .onChange(of: session.profile.lastName) { newValue in
                            if !session.profile.lastName.isEmpty {
                                formChecks["lastName"] = true
                            } else {
                                formChecks["lastName"] = false
                            }
                            buttonValidate()
                        }
                }
            }
            
            Group {
                Picker("Gender Pronouns", selection: $session.profile.pronouns) {
                    ForEach(ScreeningProfile.Pronouns.entries, id: \.self) { pronoun in
                        Text(pronoun.rawValue)
                            .tag(pronoun.rawValue)
                    }
                }
                
                HStack {
                    Text("Gender")
                    Text("*")
                        .foregroundColor(.accentColor)
                    Picker("", selection: $session.profile.gender) {
                        ForEach(ScreeningProfile.Gender.entries, id: \.self) { gender in
                            Text(gender.rawValue)
                                .tag(gender.rawValue)
                        }
                    }
                    .onChange(of: session.profile.gender) { newValue in
                        if session.profile.gender.rawValue != "Other" {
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
                    DatePicker("", selection: $session.profile.birthday, displayedComponents: .date)
                        .onChange(of: session.profile.birthday) { newValue in
                            birthdayFormat = true
                            if ageFormat == false && birthdayFormat == true {
                                ageNote = true
                                session.profile.age = Calendar.current.dateComponents([.year], from: session.profile.birthday, to: Date()).year ?? Int(Float(0))
                            } else {
                                ageFormat = false
                                birthdayFormat = false
                            }
                            
                            if session.profile.birthday <= Date.now {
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
                    Picker("Age", selection: $session.profile.age) {
                        ForEach(0 ... 100, id: \.self) { number in
                            Text("\(number)")
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(width: 150, height: 100)
                    .clipped()
                    .onChange(of: session.profile.age) { newValue in
                        ageFormat = true
                        if ageFormat == true && birthdayFormat == false {
                            ageNote = false
                            session.profile.birthday = Calendar.current.date(byAdding: .year, value: -Int(session.profile.age), to: Date()) ?? Date.now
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
                    TextField("School/Organization", text: $session.profile.organization)
                        .multilineTextAlignment(TextAlignment.trailing)
                        .onChange(of: session.profile.organization) { newValue in
                            if !session.profile.organization.isEmpty {
                                formChecks["organization"] = true
                            } else {
                                formChecks["organization"] = false
                            }
                            buttonValidate()
                        }
                }
            }
            
            Picker("Grade", selection: $session.profile.grade) {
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
                        Picker("", selection: $session.profile.race1) {
                            ForEach(ScreeningProfile.Race.entries, id: \.self) { race in
                                Text(race.rawValue)
                                    .tag(race.rawValue)
                            }
                        }
                        .onChange(of: session.profile.race1) { newValue in
                            if !session.profile.race1.rawValue.isEmpty {
                                formChecks["race"] = true
                            } else {
                                formChecks["race"] = false
                            }
                            buttonValidate()
                        }
                        
                        Picker("", selection: $session.profile.race2) {
                            ForEach(ScreeningProfile.Race.entries, id: \.self) { race in
                                Text(race.rawValue)
                                    .tag(race.rawValue)
                            }
                        }
                        
                        Picker("", selection: $session.profile.race3) {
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
                        Picker("", selection: $session.profile.ethnicity1) {
                            ForEach(ScreeningProfile.Ethnicity.entries, id: \.self) { ethnicity in
                                Text(ethnicity.rawValue)
                                    .tag(ethnicity.rawValue)
                            }
                        }
                        .onChange(of: session.profile.ethnicity1) { newValue in
                            if !session.profile.ethnicity1.rawValue.isEmpty {
                                formChecks["ethnicity"] = true
                            } else {
                                formChecks["ethnicity"] = false
                            }
                            buttonValidate()
                        }
                        
                        Picker("", selection: $session.profile.ethnicity2) {
                            ForEach(ScreeningProfile.Ethnicity.entries, id: \.self) { ethnicity in
                                Text(ethnicity.rawValue)
                                    .tag(ethnicity.rawValue)
                            }
                        }
                        
                        Picker("", selection: $session.profile.ethnicity3) {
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
                    
                    Picker("", selection: $session.profile.nativeLanguages) {
                        ForEach(ScreeningProfile.Language.entries, id: \.self) { language in
                            Text(language.rawValue)
                                .tag(language.rawValue)
                        }
                    }
                }
                HStack {
                    Text("Upload/Take a picture of child ")
                    Spacer()
                    PhotoPickerView(session: session)
                }
            }
        }
    }
}

extension ScreeningProfileView {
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
                session.loadData(bundleName: self.bundleName)
            }
        }
    }
}

struct ScreeningProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ScreeningProfileView(bundleName: "modular", session: SessionModel())
            .onAppear {
               theme()
            }
    }

    }
