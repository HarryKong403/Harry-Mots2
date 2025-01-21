//
//  SessionViewModel.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 9/16/23.
//

import SwiftUI
import Foundation
import CoreData
import Combine

@MainActor
class SessionViewModel: ObservableObject {
    enum ScreeningSection: Int, Hashable {
        case meta
        case main
        case finished
        case subjectiveAssessment
        case report
        case advancedReport
    }
    
    let masterReports: Binding<[ScreeningReport]>?
    let showingScreening: Binding<Bool>?

    var riskSummaryIsOptedOut = false
    var riskSummaryTextIsSaved = false
    
    var summaryOfConclusionsIsOptedOut = false
    var summaryOfConclusionsTextIsSaved = false
    
    var furtherTasksAndRecommendationsIsOptedOut = false
    var furtherTasksAndRecommendationsTextIsSaved = false
    
    var technologyDetailsIsOptedOut = false
    var technologyDetailsTextIsSaved = false
    
    var weakestCategoriesIsOptedOut = false
    
    @Published var observationImpressionCommentsIsOptedOut = false
    @Published var observationImpressionCommentsTextIsSaved = false
    @Published var largeObjectManipulationCommentsIsOptedOut = false
    @Published var largeObjectManipulationCommentsTextIsSaved = false
    @Published var stationaryCommentsIsOptedOut = false
    @Published var stationaryCommentsTextIsSaved = false
    @Published var locomotionCommentsIsOptedOut = false
    @Published var locomotionCommentsTextIsSaved = false
    @Published var movementCommentsIsOptedOut = false
    @Published var movementCommentsTextIsSaved = false
    @Published var graspingCommentsIsOptedOut = false
    @Published var graspingCommentsTextIsSaved = false
    @Published var visualMotorIntegrationCommentsIsOptedOut = false
    @Published var visualMotorIntegrationCommentsTextIsSaved = false
    @Published var reflexCommentsIsOptedOut = false
    @Published var reflexCommentsTextIsSaved = false
    
    @Published private var firstName = ""
    @Published private var middleName = ""
    @Published private var lastName = ""
    @Published private var emailAddress = ""
    @Published private var validEmail = false
    @Published private var country = ""
    @Published private var state = ""
    @Published private var selectedState = ""
    @Published private var city = ""
    @Published private var roles1 = 0
    @Published private var title = ""
    @Published private var organizationName = ""
    @Published private var validOrganizationName = false
    @Published private var phoneNumber = ""
    @Published private var countryCode = 0
    @Published private var validPhoneNumber = true
    @Published private var password = ""
    @Published private var confirmPassword = ""
    @Published private var matchingPassword = false
    @Published private var validPassword = [false, false, false, false]
    @Published private var passwordCriteria = ["Must have a minimum of 8 characters", "Must contain at least one number", "Must contain at least one letter", "Must contain at least one special character (!, @, #, $, &, *, ?)"]
    
    
    @Published  var captureImageToggle: Bool = false
    
    var currentBarImage: UIImage?
    var currentScatImage: UIImage?
    var currentPieImage: UIImage?
    var currentRadarImage: UIImage?

    var CSV: String?
    
    
        
    @Published var attentionSocialEmotionalFunctioningIsOptedOut = false
    @Published var attentionSocialEmotionalFunctioningTextIsSaved = false
    
    
    @Published var selectedMood = "Select Mood"
    @Published var selectedShirtColor = "Select Shirt Color"
    
    @Published var selectedCategory = "Large Object Manipulation"
    
    @Published var section: ScreeningSection? = .meta

    @Published var testConfig = ScreeningTestConfiguration()
    @Published var profile = ScreeningProfile()
    
    @Published var model: ScreeningModel?
    @Published var report: ScreeningReport?
    
    @Published var questionIndex = 0;
    
    @Published var correct: [Int: Int] = [:]
    @Published var incorrect: [Int: Int] = [:]
    @Published var skip: [Int: Int] = [:]
    
    @Published var categoryCount: [String: Int] = [:]
    @Published var scores: [String: Int] = [:]

    
    @Published var previousTestsHeader = ScreeningPreviousTestsHeader()
    
    @Published var observationImpressionText = NSAttributedString.empty
    @Published var largeObjectManipulationText = NSAttributedString.empty
    @Published var stationaryText = NSAttributedString.empty
    @Published var locomotionText = NSAttributedString.empty
    @Published var movementText = NSAttributedString.empty
    @Published var graspingText = NSAttributedString.empty
    @Published var visualMotorIntegrationText = NSAttributedString.empty
    @Published var reflexText = NSAttributedString.empty
    
    @Published var additionalCommentsText = NSAttributedString.empty
    @Published var riskSummaryText = NSAttributedString.empty
    @Published var attentionSocialEmotionalFunctioningText = NSAttributedString.empty
    @Published var summaryOfConclusionsText = NSAttributedString.empty
    @Published var furtherTasksAndRecommendationsText = NSAttributedString.empty
    @Published var technologyDetailsText = NSAttributedString.empty
    
    // load and identify charts across configure report view and final report view.
    // all the charts are automatically selected but administrators can customize and choose to deselect
    
    
    
    @Published var totalScoreIsChecked = true
    @Published var strengthIsChecked = false
    @Published var unansweredQuestionsIsChecked = true
    @Published var barChartIsChecked = true
    @Published var scatterChartIsChecked = true
    @Published var pieChartIsChecked = true
    @Published var radarChartIsChecked = true
    @Published var averageMeanIsChecked = true
    @Published var medianIsChecked = true
    @Published var stdDeviationIsChecked = true
    @Published var allCategoriesIsChecked = true
    @Published var topCategorySkippedIsChecked = true
    @Published var weakestChartIsChecked = true
    @Published var observationsImpressionsIsChecked = true
    
    
    //Usage: See ConfigureReportView.Swift
    func getSessionIDsWithDate(date: Date) -> [UUID]?{
        
        //Be careful not to create Core Data relationships from instances in one persistent store to instances of another peristent store.
        //If you need to create a realtionship between entities in different stores, e.g. SQLite & SQLite + Binary, you typically use fetched properties.
        let mobjcon = DataController().container.newBackgroundContext()

        var IDs: [UUID] = []
        
        //Use a NSPredicate to search the database for sessions between the start of the day and the end of the day
        let startDay = Calendar.current.startOfDay(for: date)
        let endDay = Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: startDay)
        
        do {
            let fetchRequest: NSFetchRequest<Session> = Session.fetchRequest()
            let sortDescriptors = NSSortDescriptor(key: "session_date", ascending: true)
            
            let predicate = NSPredicate(format: "session_date >= %@ && session_date < %@", startDay as NSDate, endDay! as NSDate)

            fetchRequest.predicate = predicate
            fetchRequest.sortDescriptors = [sortDescriptors]

            let sessions = try mobjcon.fetch(fetchRequest)
            
            if sessions.isEmpty == true {
                print("Did not find any sessions.")
            }
            
            for session in sessions {
                IDs.append(session.session_ID!)
            }
            
        } catch {
            print("Error fetching")
        }
        
        if IDs.isEmpty == false {
            return IDs
        } else {
            return nil
        }
        
    }
    
    func getSessionIDsWithFetchedProperties(date: Date) -> [UUID]? {
        //Fetched property approach, make fetch in xcdatamodel (core data model builder)
        let mobjcon = DataController().container.newBackgroundContext()

        var IDs: [UUID] = []
        
        let startDay = Calendar.current.startOfDay(for: date)
        let endDay = Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: startDay)
        
        let tmpSession = Session(context: mobjcon)
        tmpSession.fetch_start_day = startDay
        tmpSession.fetch_end_day = endDay
        //Ex. fetch using core data generated class property from fetch
        //let sessions = tmpSession.sessions_on_date
        
        //clean up tmp session
        mobjcon.delete(tmpSession)
        
//        if sessions!.isEmpty == true {
//            print("Did not find any sessions.")
//        }
//        
//        for session in sessions! {
//            IDs.append(session.session_ID!)
//        }
        
        if IDs.isEmpty == false {
            return IDs
        } else {
            return nil
        }
    
    }
    
    //Using the JSON method to get scores (METAL)
    func getScoresFromJSON() -> [Int]?{
        do {
            // Get the URL for the app's documents directory
            let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
            
            // Append the file name "session.json" to the documents directory URL
            let fileURL = documentsURL.appendingPathComponent("session.json")
            
            // Load JSON data from the file in the documents directory
            let data = try Data(contentsOf: fileURL)
            
            // Parse the JSON data
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                // Extract "scores" array from JSON
                if let scores = json["scores"] as? [Int] {


                    //return scores
                }
            }
        } catch {
            print("Error loading JSON: \(error)")
        }
        
        return nil
    }

    
    // Function to read JSON and convert to CSV
    func getCSVFromJSON() -> String? {
        do {
            // Get the URL for the app's documents directory
            let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)

            // Append the file name "session.json" to the documents directory URL
            let fileURL = documentsURL.appendingPathComponent("session.json")

            // Load JSON data from the file in the documents directory
            let data = try Data(contentsOf: fileURL)

            // Parse the JSON data
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                // Extract required fields
                guard let id = json["id"] as? String,
                      let date = json["date"] as? String,
                      let practitionerName = json["practitioner_name"] as? String,
                      let childName = json["child_name"] as? String,
                      let overrideScores = json["override_scores"] as? Bool,
                      let scores = json["scores"] as? [Int],
                      scores.count == 7 else {
                    return nil
                }

                // Define categories
                let categories = ["Reflexes", "Stationary", "Locomotion", "Movement", "Grasping", "Visual Motor Integration", "Object Manipulation"]

                // Ensure scores align with categories
                let scoresCSV = zip(categories, scores).map { "\($0): \($1)" }.joined(separator: ", ")

                // Combine all information into a CSV string
                let csvString = "ID, Date, Practitioner Name, Child Name, Override Scores, Categories\n" +
                                "\(id), \(date), \(practitionerName), \(childName), \(overrideScores), \(scoresCSV)"

                //+ First section of child profile
                //+ Create Profile Info
                //+ Buttons                //
                return csvString
            }
        } catch {
            print("Error loading JSON: \(error)")
        }

        return nil
    }

    var activeQuestion: ScreeningQuestionDescriptor {
        if let model = model {
            if !model.questions.isEmpty {
                return model.questions[self.questionIndex]
            }
        }
       // Provide a default value or handle the case when model is nil
        // For example, you can return a default question descriptor here:
        return ScreeningQuestionDescriptor(
            id: "",
            question: "No questions",
            category: "",
            subCategory: "",
            prompt: "",
            procedure: "",
            helpers: [""],
            image: "",
            childViewImage: "",
            maxTime: 0.0,
            ageRange: ""
        )
    }
    
    var activeReport: ScreeningQuestionReport {
        get {
            if let report = self.report {
                if !report.questionResults.isEmpty {
                    return report.questionResults[self.questionIndex]
                }
            }
            return ScreeningQuestionReport(description: ScreeningQuestionDescriptor(id: "", question: "", category: "", subCategory: "", prompt: "", procedure: "", helpers: [], image: "", childViewImage: "", maxTime: 0.0, ageRange: ""), index: 0, time: 0.0, prompts: 0, procedures: 0, score: false, notes: "", repeats: 0, status: 0, videoURL: nil, photo: nil)
        }
        
        set {
            if var report = self.report {
                if !report.questionResults.isEmpty {
                    report.questionResults[self.questionIndex] = newValue
                    self.report = report // Update the optional report
                }
            } else {
                // Handle the case when self.report is nil
                print("self.report is nil")
            }
        }
    }

    init(showingScreening: Binding<Bool>? = nil, masterReports: Binding<[ScreeningReport]>? = nil) {
        self.showingScreening = showingScreening;
        self.masterReports = masterReports;
    }
    
//    func loadData(bundleName: String) {
//        guard let file = Bundle.main.url(forResource: bundleName, withExtension: "json"),
//              let data = try? Data(contentsOf: file) else {
//            return
//        }
//        
//        self.loadData(json: data);
//    }
    func getAgeAppropriatePrompts(modelQuestions: ScreeningModel)  {
            // Create an array to store questions within age range
            let ageAppropriateQuestions: [ScreeningQuestionDescriptor] = []
        var screeningModelQuestions: ScreeningModel = ScreeningModel(questions: ageAppropriateQuestions)
            for question in modelQuestions.questions {
                //Age range is of format "0 to 2"
                let promptAgeRangeComponents = question.ageRange.split(separator: " to ")
                if let minAge = Int(promptAgeRangeComponents[0]) {
                    
                    let maxAgeString = promptAgeRangeComponents[1]
                    let maxAgeComponents = maxAgeString.split(separator: " ")
                    
                    if let maxAge = Int(maxAgeComponents[0]) {
                        if minAge <= profile.age && profile.age <= maxAge {
                            // Add the question to the array
                            //ageAppropriateQuestions.append(question)
                            screeningModelQuestions.questions.append(question)
                        }
                    }
                }
            }
        self.model = screeningModelQuestions
    }

//            // Replace the questions in updateModel with the appropriate questions
//            if !ageAppropriateQuestions.isEmpty {
//                self.model?.questions = ageAppropriateQuestions
//            } else {
//                let defaultQuestion = ScreeningQuestionDescriptor(
//                    id: "",
//                    question: "No prompts available for the given age.",
//                    category: "",
//                    subCategory: "",
//                    prompt: "",
//                    procedure: "",
//                    helpers: [],
//                    image: "",
//                    maxTime: 0.0,
//                    ageRange: ""
//                )
//                ageAppropriateQuestions.append(defaultQuestion)
//                self.model?.questions = ageAppropriateQuestions
//            }

    
    func loadData(bundleName: String) {
        guard let file = Bundle.main.url(forResource: bundleName, withExtension: "json") else {
            // Handle the case when the JSON file is not found
            return
        }

        do {
            let data = try Data(contentsOf: file)
            try loadData(jsonData: data)
        } catch {
            // Handle any errors that occur during data loading
            print("Error loading data: \(error)")
        }
    }


    
    func loadData(jsonData: Data) throws {
        
       
        
        let decoder = JSONDecoder()
        let model = try decoder.decode(ScreeningModel.self, from: jsonData)

      
        
        // Assign the loaded model to your property
        
//        self.model = getAgeAppropriatePrompts(model: model)
 
        getAgeAppropriatePrompts(modelQuestions:  model)
        //loads only the questions/prompts that fall within the age range of the child
   
        
        // Initialize other properties based on the loaded model if needed
//        self.report = ScreeningReport(test: self.testConfig, profile: self.profile, questionResults: model.questions.enumerated().map { (index, question) in
//            return ScreeningQuestionReport(description: question,  index: 0, time: 0.0, prompts: 0, procedures: 0, score: false, notes: "", repeats: 0, videoURL: nil, photo: nil)
//        }, subjectiveAssessment: ScreeningSubjectiveAssessment())
        if let models = self.model {
            self.report = ScreeningReport(test: self.testConfig, profile: self.profile, questionResults:  models.questions.enumerated().map({ScreeningQuestionReport(description: $1,  index: 0, time: 0.0, prompts: 0, procedures: 0, score: false, notes: "", repeats: 0, status: 0, videoURL: nil, photo: nil)}), subjectiveAssessment: ScreeningSubjectiveAssessment());
        }
       // self.questionIndex = 0
        self.section = .main
    }
        


    //goes to next question OR goes to finished if no more exist
    func nextQuestion() {
        if let model = model {
            if (self.questionIndex < model.questions.count - 1) {
                self.questionIndex += 1
            } else {
                self.section = .finished;
            }
        }
    }
    
    func previousQuestion() {
        if (self.questionIndex > 0) {
            self.questionIndex -= 1
        }
    }
}
