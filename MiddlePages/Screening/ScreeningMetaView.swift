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
    
    var configuration: some View {
        Form {
            Section(header: Text("Configuration"), footer: Text("Use the 'Unlimited' time limit option for a criterion based test")) {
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
            
            NavigationLink(destination: { self.categories }) {
                Text("Categories")
            }
        }
        .themed("Screening Configuration")
    }
    
    //dynamically loaded based on time limit
    var categories: some View {
        Form {
            Section(header: Text("Categories")) {
                ForEach(ScreeningTestConfiguration.Categories.entries, id: \.self) { category in
                    Toggle(isOn: Binding(get: {
                        return session.testConfig.categories.contains(category)
                    }, set: { on in
                        if on {
                            session.testConfig.categories.insert(category)
                        } else {
                            session.testConfig.categories.remove(category)
                        }
                    })) {
                        Text(category.rawValue)
                            .tag(category.rawValue)
                    }
                }    
            }
            
            NavigationLink(destination: { self.profile }) {
                Text("Profile")
            }
        }
        .themed("Screening Categories")
    }
    
    var start: some View {
        Button("Start Session") {
            session.loadData(bundleName: self.bundleName)
        }
        .padding()
        .background(Color.blue)
        .foregroundColor(Color.white)
        .cornerRadius(20)
        .padding()
        .frame(maxWidth: .infinity)
    }
    
    var profile: some View {
        VStack {
            Form {
                Section(header: Text("Profile")) {
                    
                    TextField("First Name", text: $session.profile.firstName)
                    TextField("Middle Name", text: $session.profile.middleName)
                    TextField("Last Name", text: $session.profile.lastName)
                    
                    Picker("Gender", selection: $session.profile.gender) {
                        ForEach(ScreeningProfile.Gender.entries, id: \.self) { gender in
                            Text(gender.rawValue)
                                .tag(gender.rawValue)
                        }
                    }
                    
                    DatePicker("Birthday", selection: $session.profile.birthday, displayedComponents: .date)
                    
                    TextField("School", text: $session.profile.school)
                    TextField("Grade", text: $session.profile.grade)
                    TextField("Race", text: $session.profile.race)
                    TextField("Ethnicity", text: $session.profile.ethnicity)
                    TextField("Native Language(s)", text: $session.profile.nativeLanguages)
                }
                
                Section(header: Text("Test Environment")) {
                    TextField("Specialist Name", text: $session.profile.specialistName)
                    TextField("Clinician Name", text: $session.profile.clinicianName)
                    TextField("Screening Location", text: $session.profile.screeningLocation)
                    DatePicker("Exam Date", selection: $session.profile.date, displayedComponents: .date)
                }
                
                self.start
            }
            .themed("Screening Profile")
            
            NavigationLink(destination: ScreeningQuestionView(session: session), tag: ScreeningSession.ScreeningSection.main, selection: $session.section) {
                EmptyView()
            }
        }
        .onAppear {
            self.session.section = .meta;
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
