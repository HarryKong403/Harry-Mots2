
//  FinalScreeningProfileView.swift
//  MiddlePages
//
//  Created by yasmin aref on 7/11/23.
//

import SwiftUI

struct FinalProfileView: View {
    let bundleName: String
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    @State private var ageFormat = false
    @State private var birthdayFormat = false
    @State private var ageNote = true
    
    @State private var selectedCountry = ""
    @State private var selectedPronoun = 0
    @State private var showingAlert = false
    
    @State private var buttonColor = Color(.systemGray6)
    @State private var buttonFontColor = Color.gray
    let alertText = "Note: \nSome questions require a book, a pencil, and a table. \nPlease tell the child they will sometimes be shown the pictures and other times will not. \nWhen done press 'OK' to start screening."
    @State private var formChecks = ["specialistFirstName": true,
                                     "specialistLastName": true,
                                     "specialistEmail": true,
                                     "teacherPcpFirstName": true,
                                     "teacherPcpLastName": true,
                                     "teacherPcpEmail": true,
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
                        sessionViewModel.loadData(bundleName: self.bundleName)
                    }
                }
            }
            
            NavigationLink(destination: QuestionView().environmentObject(sessionViewModel), tag: SessionViewModel.ScreeningSection.main, selection: $sessionViewModel.section) {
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
            
            childProfile.visionTestDate = sessionViewModel.profile.visionTestDate
            childProfile.visionTestPassed = sessionViewModel.profile.visionTestResult.rawValue
            childProfile.hearingTestDate = sessionViewModel.profile.hearingTestDate
            childProfile.hearingTestPassed = sessionViewModel.profile.hearingTestResult.rawValue
            
            childProfile.specialistFirstName = sessionViewModel.profile.specialistFirstName
            childProfile.specialistLastName = sessionViewModel.profile.specialistLastName
            childProfile.specialistEmail = sessionViewModel.profile.specialistEmail
            childProfile.teacherPCPFirstName = sessionViewModel.profile.teacherPcpFirstName
            childProfile.teacherPCPLastName = sessionViewModel.profile.teacherPcpLastName
            childProfile.teacherPCPEmail = sessionViewModel.profile.teachPcpEmail
            childProfile.country = sessionViewModel.profile.screeningLocationCountry
            childProfile.state = sessionViewModel.profile.screeningLocationState
            childProfile.city = sessionViewModel.profile.screeningLocationCity
            childProfile.examDate = sessionViewModel.profile.date
            childProfile.examRoomDepartment = sessionViewModel.profile.room_department
            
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
                DatePicker("Vision Test Date", selection: $sessionViewModel.profile.visionTestDate, displayedComponents: .date)
                
                if sessionViewModel.profile.visionTestDate < sessionViewModel.profile.birthday {
                    Text("Invalid Vision Test Date: ")
                        .foregroundColor(.red)
                    Text("Patient's vision test be performed after their birthday.")
                        .font(.body .bold())
                }
                
                if sessionViewModel.profile.visionTestExpiration == true {
                    Text("Vision Test Expired: ")
                        .foregroundColor(.red)
                    Text("Patient's vision test has exceeded it's 3 year limit. Please schedule/perform a new vision test.")
                        .font(.body .bold())
                }
            }
            
            HStack {
                Text("Vision Test Passed")
                Spacer()
                Picker("Vision Test Passed", selection: $sessionViewModel.profile.visionTestResult) {
                    ForEach(ScreeningProfile.testStatuses.entries, id: \.self) { status in
                        Text(status.rawValue)
                            .tag(status.rawValue)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .frame(width: 600)
            }
            
            VStack {
                DatePicker("Hearing Test Date", selection: $sessionViewModel.profile.hearingTestDate, displayedComponents: .date)
                
                if sessionViewModel.profile.hearingTestDate < sessionViewModel.profile.birthday {
                    Text("Invalid Hearing Test Date: ")
                        .foregroundColor(.red)
                    Text("Patient's hearing test must be performed after their birthday.")
                        .font(.body .bold())
                }
                
                if sessionViewModel.profile.hearingTestExpiration == true {
                    Text("Hearing Test Expired: ")
                        .foregroundColor(.red)
                    Text("Patient's hearing test has exceeded it's 3 year limit. Please schedule/perform a new hearing test.")
                        .font(.body .bold())
                }
            }
            
            HStack {
                Text("Hearing Test Passed")
                Spacer()
                Picker("Hearing Test Passed", selection: $sessionViewModel.profile.hearingTestResult) {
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
                    TextField("Specialist First Name", text: $sessionViewModel.profile.specialistFirstName)
                        .multilineTextAlignment(TextAlignment.trailing)
                        .autocorrectionDisabled(true)
                        .onChange(of: sessionViewModel.profile.specialistFirstName) { newValue in
                            if !sessionViewModel.profile.specialistFirstName.isEmpty {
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
                    TextField("Specialist Last Name", text: $sessionViewModel.profile.specialistLastName)
                        .multilineTextAlignment(TextAlignment.trailing)
                        .autocorrectionDisabled(true)
                        .onChange(of: sessionViewModel.profile.specialistLastName) { newValue in
                            if !sessionViewModel.profile.specialistLastName.isEmpty {
                                formChecks["specialistLastName"] = true
                            } else {
                                formChecks["specialistLastName"] = false
                            }
                            buttonValidate()
                        }
                }
                
                HStack {
                    Text("Specialist Email")
                    TextField("Specialist Email", text: $sessionViewModel.profile.specialistEmail)
                        .multilineTextAlignment(TextAlignment.trailing)
                        .onChange(of: sessionViewModel.profile.specialistEmail) {
                            if !sessionViewModel.profile.specialistEmail.isEmpty {
                                if sessionViewModel.profile.specialistEmail.contains("@") && sessionViewModel.profile.specialistEmail.count > 3 {
                                    formChecks["specialistEmail"] = true
                                } else {
                                    formChecks["specialistEmail"] = false
                                }
                                buttonValidate()
                            }
                        }
                }
            }
            
            Group {
                HStack {
                    Text("Teacher/PCP First Name")
                    TextField("Teacher/PCP First Name", text: $sessionViewModel.profile.teacherPcpFirstName)
                        .multilineTextAlignment(TextAlignment.trailing)
                }
                
                HStack {
                    Text("Teacher/PCP Last Name")
                    TextField("Teacher/PCP Last Name", text: $sessionViewModel.profile.teacherPcpLastName)
                        .multilineTextAlignment(SwiftUI.TextAlignment.trailing)
                }
                
                HStack {
                    Text("Teacher/PCP Email")
                    TextField("Teacher/PCP Email", text: $sessionViewModel.profile.teachPcpEmail)
                        .multilineTextAlignment(TextAlignment.trailing)
                        .onChange(of: sessionViewModel.profile.teachPcpEmail) {
                            if !sessionViewModel.profile.teachPcpEmail.isEmpty {
                                if sessionViewModel.profile.teachPcpEmail.contains("@") && sessionViewModel.profile.teachPcpEmail.count > 3 {
                                    formChecks["teachPcpEmail"] = true
                                } else {
                                    formChecks["teachPcpEmail"] = false
                                }
                                buttonValidate()
                            }
                        }
                }
            }
            
            Group {
                HStack {
                    Text("Country")
                    Text("*")
                        .foregroundColor(.accentColor)
                    Picker("", selection: $sessionViewModel.profile.screeningLocationCountry) {
                        Text("Select")
                            .tag("")
                        ForEach(LocationViewModel.countries.sorted { $0 < $1 }, id: \.self) { country in
                            Text(country)
                        }
                    }
                    .onChange(of: sessionViewModel.profile.screeningLocationCountry) { newValue in
                        if !sessionViewModel.profile.screeningLocationCountry.isEmpty {
                            formChecks["country"] = true
                        } else {
                            formChecks["country"] = false
                        }
                        buttonValidate()
                    }
                }
                
                Picker("State/Province/Prefecture", selection: $sessionViewModel.profile.screeningLocationState) {
                    if sessionViewModel.profile.screeningLocationCountry == "Canada" {
                        ForEach(LocationViewModel.CANProvinces.entries, id: \.self) { state in
                            Text(state.rawValue)
                                .tag(state.rawValue)
                        }
                    } else if sessionViewModel.profile.screeningLocationCountry == "United Kingdom" {
                        ForEach(LocationViewModel.UKProvinces.entries, id: \.self) { state in
                            Text(state.rawValue)
                                .tag(state.rawValue)
                        }
                    } else if sessionViewModel.profile.screeningLocationCountry == "United States" {
                        ForEach(LocationViewModel.USStates.entries, id: \.self) { state in
                            Text(state.rawValue)
                                .tag(state.rawValue)
                        }
                    } else {
                        Text("Other")
                    }
                }
                
                HStack {
                    Text("City/Town")
                    Spacer()
                    TextField("Enter City Name...", text: $sessionViewModel.profile.screeningLocationCity)
                        .frame(width: 250)
                        .multilineTextAlignment(.trailing)
                }
            }
            
            DatePicker("Exam Date", selection: $sessionViewModel.profile.date, displayedComponents: .date)
            
            HStack {
                Text("Exam Room/Department")
                TextField("Exam Room/Department", text: $sessionViewModel.profile.room_department)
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
                sessionViewModel.loadData(bundleName: self.bundleName)
            }
        }
    }
}
#Preview {
    FinalProfileView(bundleName: "modular")
        .environmentObject(SessionViewModel())
        .onAppear {
            theme()
        }
}
