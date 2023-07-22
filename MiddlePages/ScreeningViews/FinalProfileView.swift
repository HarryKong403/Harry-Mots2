
//  FinalScreeningProfileView.swift
//  MiddlePages
//
//  Created by yasmin aref on 7/11/23.
//

import SwiftUI

struct FinalProfileView: View {
    let bundleName: String
    @StateObject var session: SessionModel
    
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
              
            Text("SCREENING ENVIROMENT")
                .font(.inriaBold)
//                .foregroundColor(Color.black)
//                .foregroundColor(Color("AccentColor"))
                .frame(maxWidth: .infinity)
                .padding(.top, 30)
            
            indicatesRequiredField
            
            Form {
                
                relatedExamsSection
                
                screeningEnviromentSection

                
                // Push data to CoreData once the button is clicked and form is validated
                
                startSessionButton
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
            
            NavigationLink(destination: QuestionView(session: session), tag: SessionModel.ScreeningSection.main, selection: $session.section) {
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
    
    }


// COMPONENTS

extension FinalProfileView{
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
                    .foregroundColor(.gray)

                LinearGradient(colors: [.gray, .gray], startPoint: .leading, endPoint: .trailing)
                    .frame(width: 200,height: 10)
                    .cornerRadius(20)
            }
            VStack{
                Text("Screening Enviroment")
                    .foregroundColor(.green)
                    .font(.inriaSmall)
                    .bold()
                LinearGradient(colors: [.green, .green], startPoint: .leading, endPoint: .trailing)
                    .frame(width: 200,height: 10)
                    .cornerRadius(20)
            }
        }
    }
}

extension FinalProfileView{
    var indicatesRequiredField: some View{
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

extension FinalProfileView{
    var relatedExamsSection: some View{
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
    }
}

extension FinalProfileView{
    var screeningEnviromentSection: some View{
        Section(header: Text("Screening Environment")) {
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
                        ForEach(LocationViewModel.countries.sorted { $0 < $1 }, id: \.self) { country in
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
                        ForEach(LocationViewModel.CANProvinces.entries, id: \.self) { state in
                            Text(state.rawValue)
                                .tag(state.rawValue)
                        }
                    } else if session.profile.screeningLocationCountry == "United Kingdom" {
                        ForEach(LocationViewModel.UKProvinces.entries, id: \.self) { state in
                            Text(state.rawValue)
                                .tag(state.rawValue)
                        }
                    } else if session.profile.screeningLocationCountry == "United States" {
                        ForEach(LocationViewModel.USStates.entries, id: \.self) { state in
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
            
            HStack {
                Text("Exam Room/Department")
                TextField("Exam Room/Department", text: $session.profile.room_department)
                    .multilineTextAlignment(TextAlignment.trailing)
            }
            
        }
    }
}

extension FinalProfileView{
    var startSessionButton: some View{
        Button("Start Session") {
            formValidate()
        }
        .listRowBackground(Color.clear)
        .padding()
        .background(Color("AccentColor"))
        .foregroundColor(.white)
        .font(.inria)
        .bold()
        .cornerRadius(20)
        .padding()
        .frame(maxWidth: .infinity)
        .alert(alertText, isPresented: $showingAlert) {
            Button("OK", role: .cancel) {
                session.loadData(bundleName: self.bundleName)
            }
        }
    }
}
struct FinalProfileView_Previews: PreviewProvider {
    static var previews: some View {
        FinalProfileView(bundleName: "modular", session: SessionModel())
            .onAppear {
                theme()
            }
    }
}
