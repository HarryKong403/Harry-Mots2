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
    
    
    // Provide variables access to the CoreData model
    @Environment(\.managedObjectContext) var moc
    
    // Initialize a state to check whether the form has been filled out correctly
    @State private var validScreeningProfile = false
        
    var configuration: some View {
        VStack{
            progressBar
            
            Text("TRIAL SETUP")
                .font(.inriaBold)
                .foregroundColor(Color("AccentColor"))
                .frame(maxWidth: .infinity)
                .padding(.top, 30)
            
            Form {
                introduction
                
                configurationSection
                
                categoriesSection
            }
            
            .themed("Screening Configuration")
            
            continueButton
        }
        .background(Color.background.ignoresSafeArea())
    }
    
    var body: some View {
        self.configuration
    }
}

// COMPONENTS

extension ScreeningMetaView{
    var progressBar: some View{
        HStack{
            VStack{
                Text("Screening Configuration")
                    .font(.inriaSmall)
                    .bold()
                    .foregroundColor(Color.green)
                LinearGradient(colors: [.green, .green], startPoint: .leading, endPoint: .trailing)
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
                    .foregroundColor(.gray)
                    .font(.inriaSmall)

                LinearGradient(colors: [.gray, .gray], startPoint: .leading, endPoint: .trailing)
                    .frame(width: 200,height: 10)
                    .cornerRadius(20)
            }
        }
    }
}

extension ScreeningMetaView{
    var introduction: some View{
        Section(header:Text("Instructions:")){
            
            Text("Select the appropriate age range and time limit using the drop-down menu. To complete the full criterion-based test select 'Unlimited' time. Otherwise, you will only be allowed select the appropriate amount of testing categories based on your chosen age range and time limit.")
                .foregroundColor(.gray)
                .multilineTextAlignment(.leading)
                .lineLimit(nil)
                .font(.system(size: 24))
                .padding(.top, 5)
            
        }
        .padding(.top, -10)
    }
}

extension ScreeningMetaView{
   
    var configurationSection: some View{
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
    }
}

extension ScreeningMetaView{
    var categoriesSection: some View{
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
                })){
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
                
                //if they select unlimited time they cannot change the toggles
                
                .disabled(session.testConfig.timeLimit == .unlimited)
            }
        }
    }
}

extension ScreeningMetaView{
    var continueButton: some View{
        NavigationLink(destination: ScreeningProfileView(bundleName: self.bundleName, session: session)) {
            Text("Continue")
        }
            .listRowBackground(Color.background)
            .padding()
            .background(Color("AccentColor"))
            .foregroundColor(.white)
            .font(.inria)
            .bold()
            .cornerRadius(20)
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
