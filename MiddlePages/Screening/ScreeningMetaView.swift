//
//  ScreeningMetaView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/20/22.
//

import SwiftUI

/* Gathers information about the target and how to format the test */
//separate time limit and categories
//locally determine number of elements for each category
struct ScreeningMetaView: View {
    #warning("TODO -> fill this in with URL loading at some point")
    let bundleName: String
    @StateObject var session: ScreeningSession
    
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
        
    var configuration: some View {
            Form {
                Section(header:Text("Trial Setup")
                    .font(.system(size: 40))
                    .foregroundColor(Color("AccentColor"))
                    .frame(maxWidth: .infinity)
                    .padding(.top, 40)
                    ){}
          
                    Section(header:Text("Instructions:")){
                        
                        Text("Select the appropriate age range and time limit using the drop-down menu. To complete the full criterion-based test select 'Unlimited' time. Otherwise, you will only be allowed select the appropriate amount of testing categories based on your chosen age range and time limit.")
                            .foregroundColor(.gray)
                            .lineLimit(nil)
                            .font(.system(size: 24))
                        
                        
                    }
                    
                    Section(header: Text("Configuration")) {
                        
                        Picker("Age Range", selection: $session.testConfig.ageRange) {
                            ForEach(ScreeningTestConfiguration.AgeRange.entries, id: \.self) { range in
                                Text(range.rawValue)
                                    .tag(range.rawValue)
                            }
                        }
                        
                        Picker("Time Limit", selection: $session.testConfig.timeLimit) {
                            ForEach(ScreeningTestConfiguration.TimeLimit.entries, id: \.self) { limit in
                                Text(limit.rawValue)
                                    .tag(limit.rawValue)
                            }
                        }
                    }
                
                Section(header: Text("Categories")) {
                    
                    ForEach(ScreeningTestConfiguration.Categories.entries, id: \.self) { category in
                        Toggle(isOn: Binding(get: {
                            return session.testConfig.categories.contains(category)
                        }, set: { on in
                            if on {
                                session.testConfig.categories.insert(category)
    //                            selectedCategory = category.rawValue
                            } else {
                                session.testConfig.categories.remove(category)
                                //selectedCategory = ""
                            }
                        })) {
                            HStack{
                                Text(category.rawValue)
                                    .tag(category.rawValue)
                                Spacer()
                                
                                let availableQuestions = 2 // Replace with the actual logic to determine the number of available questions for this category and age group
                                
                                let totalQuestions = 3

                                Text("\(availableQuestions)/\(totalQuestions) questions available for this age group")
                                    .font(.inriaSmall)
                                    .foregroundColor(.gray)
                                        }
                        }
                        .disabled(session.testConfig.timeLimit == .unlimited)
                    }
                }
                Section(header: Text("Create Profile")) {
                        NavigationLink(destination: { self.profile }) {
                            Text("Background Information")
                        }
                    }
            }
     
            .themed("Screening Configuration")
        }
    
    var profile: some View {
        VStack {
            HStack {
                Text("Indicates required field")
                    .font(.inriaSmall)
                Text("*")
                    .foregroundColor(.accentColor)
                    .font(.title)
            }

            Form {
                Section(header: Text("Profile")) {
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
                                .frame(width: 200)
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
                            .frame(width: 200)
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
                            Text("Race")
                            Text("*")
                                .foregroundColor(.accentColor)
                            Picker("", selection: $session.profile.race) {
                                ForEach(ScreeningProfile.Race.entries, id: \.self) { race in
                                    Text(race.rawValue)
                                        .tag(race.rawValue)
                                }
                            }
                            .onChange(of: session.profile.race) { newValue in
                                if !session.profile.race.rawValue.isEmpty {
                                    formChecks["race"] = true
                                } else {
                                    formChecks["race"] = false
                                }
                                buttonValidate()
                            }
                        }
                        
                        
                        HStack {
                            Text("Ethnicity")
                            Text("*")
                                .foregroundColor(.accentColor)
                            Picker("", selection: $session.profile.ethnicity) {
                                ForEach(ScreeningProfile.Ethnicity.entries, id: \.self) { ethnicity in
                                    Text(ethnicity.rawValue)
                                        .tag(ethnicity.rawValue)
                                }
                            }
                            .onChange(of: session.profile.ethnicity) { newValue in
                                if !session.profile.ethnicity.rawValue.isEmpty {
                                    formChecks["ethnicity"] = true
                                } else {
                                    formChecks["ethnicity"] = false
                                }
                                buttonValidate()
                            }
                        }
                        
                        HStack {
                            Text("Native Language(s)")
                            TextField("Native Language(s)", text: $session.profile.nativeLanguages)
                                .multilineTextAlignment(TextAlignment.trailing)
                        }
                    }
                }
                
                HStack {
                    Spacer()
                    Text("(Scroll down for more)")
                        .foregroundColor(.accentColor)
                        .font(.inriaSmall)
                    Spacer()
                }
                .listRowBackground(Color.background)

                
                Section(header: Text("Test Environment")) {
                    Group {
                        HStack {
                            Text("Specialist First Name")
                            Text("*")
                                .foregroundColor(.accentColor)
                            TextField("Specialist First Name", text: $session.profile.specialistFirstName)
                                .multilineTextAlignment(TextAlignment.trailing)
                                .autocorrectionDisabled(true)
                                .onChange(of: session.profile.specialistFirstName) { newValue in
                                    if !session.profile.specialistFirstName.isEmpty {
                                        formChecks["specialistFirstName"] = true
                                    } else {
                                        formChecks["specialistFirstName"] = false
                                    }
                                    buttonValidate()
                                }
                        }
                        HStack {
                            Text("Specialist Last Name")
                            Text("*")
                                .foregroundColor(.accentColor)
                            TextField("Specialist Last Name", text: $session.profile.specialistLastName)
                                .multilineTextAlignment(TextAlignment.trailing)
                                .autocorrectionDisabled(true)
                                .onChange(of: session.profile.specialistLastName) { newValue in
                                    if !session.profile.specialistLastName.isEmpty {
                                        formChecks["specialistLastName"] = true
                                    } else {
                                        formChecks["specialistLastName"] = false
                                    }
                                    buttonValidate()
                                }
                        }
                    }
                    
                    Group {
                        HStack {
                            Text("Teacher/PCP First Name")
                            TextField("Teacher/PCP First Name", text: $session.profile.teacher_pcpFirstName)
                                .multilineTextAlignment(TextAlignment.trailing)
                        }
                        
                        HStack {
                            Text("Teacher/PCP Last Name")
                            TextField("Teacher/PCP Last Name", text: $session.profile.teacher_pcpLastName)
                                .multilineTextAlignment(SwiftUI.TextAlignment.trailing)
                        }
                    }
                    
                    Group {
                        HStack {
                            Text("Country")
                            Text("*")
                                .foregroundColor(.accentColor)
                            Picker("", selection: $session.profile.screeningLocationCountry) {
                                Text("Select")
                                    .tag("")
                                ForEach(ScreeningLocation.countries.sorted { $0 < $1 }, id: \.self) { country in
                                    Text(country)
                                }
                            }
                            .onChange(of: session.profile.screeningLocationCountry) { newValue in
                                if !session.profile.screeningLocationCountry.isEmpty {
                                    formChecks["country"] = true
                                } else {
                                    formChecks["country"] = false
                                }
                                buttonValidate()
                            }
                        }
                        
                        Picker("State/Province/Prefecture", selection: $session.profile.screeningLocationState) {
                            if session.profile.screeningLocationCountry == "Canada" {
                                ForEach(ScreeningLocation.CANProvinces.entries, id: \.self) { state in
                                    Text(state.rawValue)
                                        .tag(state.rawValue)
                                }
                            } else if session.profile.screeningLocationCountry == "United Kingdom" {
                                ForEach(ScreeningLocation.UKProvinces.entries, id: \.self) { state in
                                    Text(state.rawValue)
                                        .tag(state.rawValue)
                                }
                            } else if session.profile.screeningLocationCountry == "United States" {
                                ForEach(ScreeningLocation.USStates.entries, id: \.self) { state in
                                    Text(state.rawValue)
                                        .tag(state.rawValue)
                                }
                            } else {
                                Text("Other")
                            }
                        }
                        
                        HStack {
                            Text("City/Town (Optional)")
                            Spacer()
                            TextField("Enter City Name...", text: $session.profile.screeningLocationCity)
                                .frame(width: 250)
                                .multilineTextAlignment(.trailing)
                        }
                    }
                    
                    DatePicker("Exam Date", selection: $session.profile.date, displayedComponents: .date)
                }

                
                Section(header: Text("Related Exams")) {
                    VStack {
                        DatePicker("Vision Test Date", selection: $session.profile.visionTestDate, displayedComponents: .date)
                        
                        if session.profile.visionTestDate < session.profile.birthday {
                            Text("Invalid Vision Test Date: ")
                                .foregroundColor(.red)
                            Text("Patient's vision test be performed after their birthday.")
                                .font(.body .bold())
                        }
                        
                        if session.profile.visionTestExpiration == true {
                            Text("Vision Test Expired: ")
                                .foregroundColor(.red)
                            Text("Patient's vision test has exceeded it's 3 year limit. Please schedule/perform a new vision test.")
                                .font(.body .bold())
                        }
                    }
                    
                    HStack {
                        Text("Vision Test Passed")
                        Spacer()
                        Picker("Vision Test Passed", selection: $session.profile.visionTestResult) {
                            ForEach(ScreeningProfile.testStatuses.entries, id: \.self) { status in
                                Text(status.rawValue)
                                    .tag(status.rawValue)
                            }
                        }
                        .pickerStyle(SegmentedPickerStyle())
                        .frame(width: 600)
                    }
                    
                    VStack {
                        DatePicker("Hearing Test Date", selection: $session.profile.hearingTestDate, displayedComponents: .date)
                        
                        if session.profile.hearingTestDate < session.profile.birthday {
                            Text("Invalid Hearing Test Date: ")
                                .foregroundColor(.red)
                            Text("Patient's hearing test must be performed after their birthday.")
                                .font(.body .bold())
                        }
                        
                        if session.profile.hearingTestExpiration == true {
                            Text("Hearing Test Expired: ")
                                .foregroundColor(.red)
                            Text("Patient's hearing test has exceeded it's 3 year limit. Please schedule/perform a new hearing test.")
                                .font(.body .bold())
                        }
                    }
                    
                    HStack {
                        Text("Hearing Test Passed")
                        Spacer()
                        Picker("Hearing Test Passed", selection: $session.profile.hearingTestResult) {
                            ForEach(ScreeningProfile.testStatuses.entries, id: \.self) { status in
                                Text(status.rawValue)
                                    .tag(status.rawValue)
                            }
                        }
                        .pickerStyle(SegmentedPickerStyle())
                        .frame(width: 600)
                    }
                }
                
                
                
                // Push data to CoreData once the button is clicked and form is validated
                Button("Start Session") {
                    formValidate()
                }
                .padding()
                .background(buttonColor)
                .foregroundColor(buttonFontColor)
                .cornerRadius(20)
                .padding()
                .frame(maxWidth: .infinity)
                .alert(alertText, isPresented: $showingAlert) {
                    Button("OK", role: .cancel) {
                        session.loadData(bundleName: self.bundleName)
                    }
                }
            }
            .themed("Screening Profile")
            .toolbar {
                Button("Start Session") {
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
            
            NavigationLink(destination: ScreeningQuestionView(session: session), tag: ScreeningSession.ScreeningSection.main, selection: $session.section) {
                EmptyView()
            }
        }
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
            childProfile.race = session.profile.race.rawValue
            childProfile.ethnicity = session.profile.ethnicity.rawValue
            childProfile.languages = session.profile.nativeLanguages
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
            
            try? moc.save()
        }
    }
    
    var body: some View {
        self.configuration
    }
}

struct ScreeningMetaView_Previews: PreviewProvider {
    static var previews: some View {
        ScreeningMetaView(bundleName: "modular", session: ScreeningSession())
            .onAppear {
               theme()
            }
    }
}

