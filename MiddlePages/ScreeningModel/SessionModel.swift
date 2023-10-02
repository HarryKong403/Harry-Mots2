//
//  ScreeningViewModel.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/16/22.
//

import Foundation
import SwiftUI

struct ScreeningQuestionReport {
    let description: ScreeningQuestionDescriptor
    let index: Int
   
    var time: TimeInterval
    var prompts: Int
    var procedures: Int
    var score: Bool
    var notes: String
    var repeats: Int
    var correct: Bool
    var incorrect: Bool
    var skip: Bool
   
    var videoURL: NSURL?
    var photo: UIImage?
}

struct ScreeningQuestionDescriptor: Codable {
    let id: String
    let question: String
    let category: String
    let subCategory: String
    let prompt: String
    let procedure: String
    
    let helpers: [String]
    
    let image: String //image id
    let maxTime: TimeInterval
    let ageRange: String
}



struct ScreeningSubjectiveQuestion {
    let title: String
    var answer: Float
    var notApplicable: Bool = false
}

struct ScreeningSubjectiveAssessment {
    var performance1 = ScreeningSubjectiveQuestion(title: "Independent Movement", answer: 3, notApplicable: false)
    var performance2 = ScreeningSubjectiveQuestion(title: "Adaptation Skill Level", answer: 5, notApplicable: false)
    var performance3 = ScreeningSubjectiveQuestion(title: "Intelligibility", answer: 2, notApplicable: false)
    
    
    
    var questions: [ScreeningSubjectiveQuestion] {
        get {
            [performance1, performance2, performance3]
        }
        
        set {
            performance1 = newValue[0];
            performance2 = newValue[1];
            performance3 = newValue[2];
        }
    }
}

struct ScreeningModel: Codable {
    var questions: [ScreeningQuestionDescriptor];
}

struct PreviousTests {
    let name: String = "NLL-A"
    let score: String = "75"
    let date: String = "06/28/2023"
    
    var previousTests: [PreviousTests]
}



struct ScreeningReport: Identifiable, Hashable {
    var observationImpressionCommentsIsOptedOut = false
    var observationImpressionCommentsTextIsSaved = false
    
    var attentionSocialEmotionalFunctioningIsOptedOut = false
    var attentionSocialEmotionalFunctioningTextIsSaved = false
    
    var riskSummaryIsOptedOut = false
    var riskSummaryTextIsSaved = false
    
    var summaryOfConclusionsIsOptedOut = false
    var summaryOfConclusionsTextIsSaved = false
    
    var furtherTasksAndRecommendationsIsOptedOut = false
    var furtherTasksAndRecommendationsTextIsSaved = false
    
    var technologyDetailsIsOptedOut = false
    var technologyDetailsTextIsSaved = false
    
    var weakestCategoriesIsOptedOut = false
    
    var id: String {
        databaseID
    }
    
    let databaseID: String = UUID().uuidString
    
    let test: ScreeningTestConfiguration;
    let profile: ScreeningProfile
    
    var questionResults: [ScreeningQuestionReport]
    var subjectiveAssessment: ScreeningSubjectiveAssessment
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(databaseID);
    }
    
    public static func == (lhs: ScreeningReport, rhs: ScreeningReport) -> Bool {
        return lhs.databaseID == rhs.databaseID;
    }
    
    var score: Int {
        questionResults.reduce(0, {$0 + ($1.score ? 1 : 0)})
    }
}

struct ScreeningTestConfiguration {
    
    enum AgeRange: String, CaseIterable {
        case zeroToOne
        case zeroToTwo
        case zeroToThree
        case oneToTwo
        case twoToThree
        case twoToFour
        case twoToSix
        case treeToFour
        case treeToFive
        case fourToFive
        case fourToSix
        case fourToSeven
        case fiveToSix
        case fiveToSeven
        case fiveToEight
        case sixToEight
        case tenPlus
        
        
        var title: String {
            switch self {
            case .zeroToOne: return "0 to 1 years"
            case .zeroToTwo: return  "0 to 2 years"
            case .zeroToThree: return "0 to 3 years"
            case .oneToTwo: return "1 to 2 years"
            case .twoToThree: return "2 to 3 years"
            case .twoToFour: return "2 to 4 years"
            case .twoToSix: return "2 to 6 years"
            case .treeToFour: return "3 to 4 years"
            case .treeToFive: return "3 to 5 years"
            case .fourToFive: return "4 to 5 years"
            case .fourToSix: return "4 to 6 years"
            case .fourToSeven: return "4 to 7 years"
            case .fiveToSix: return "5 to 6 years"
            case .fiveToSeven: return "5 to 7 years"
            case .fiveToEight: return "5 to 8 years"
            case .sixToEight: return "6 to 8 years"
            case .tenPlus: return  "10+ years"
            }
            
        }
        static let entries: [AgeRange] = [.zeroToOne, .zeroToTwo, .zeroToThree, .oneToTwo, .twoToThree, .twoToFour, .twoToSix, .treeToFour, .treeToFive, .fourToFive, .fourToSix, .fourToSeven, .fiveToSix, .fiveToSeven, .fiveToEight, .sixToEight, .tenPlus]
    }
    
    enum TimeLimit: String {
        case five      = "5 min"
        case ten       = "10 min"
        case twenty    = "20 min"
        case thirty    = "30 min"
        case unlimited = "Unlimited"
        
        static let entries: [TimeLimit] = [.five, .ten, .twenty, .thirty, .unlimited]
    }
   
    /* not implemented as an option set, since that's annoying to iterate on */
    enum Categories: String , CaseIterable {
                case reflex     = "Large Object Manipulation"
                case stationary = "Stationary"
                case locomotion    = "Locomotion"
                case movement = "Movement"
                case grasping = "Grasping"
                case visualMotorIntegration  = "Visual Motor Integration"
                case largeObjectManipulation  = "Reflex"
                
            static let entries: [Categories] = [.largeObjectManipulation, .stationary, .locomotion, .movement, .grasping, .visualMotorIntegration, .reflex]
        }
    
    var ageRange: AgeRange = .zeroToTwo;
    var timeLimit: TimeLimit = .unlimited
    var categories: Set<Categories> = Set(Categories.entries)
}

struct ScreeningProfile {
    
    enum Gender: String {
        case male = "Male"
        case female = "Female"
        case intersex = "Intersex"
        case transexual = "Transexual"
        case nonconforming = "Non-confrming"
        case other = "Other"
        
        static let entries: [Gender] = [.male, .female, .intersex, .transexual, .nonconforming, .other]
    }
    
    enum Grade: String {
        case prek = "Pre-K"
        case k = "Kindergarten"
        case first = "1"
        case second = "2"
        case third = "3"
        case fourth = "4"
        case fifth = "5"
        case sixth = "6"
        case seventh = "7"
        case eighth = "8"
        case ninth = "9"
        case tenth = "10"
        case eleventh = "11"
        case twelfth = "12"
        case thirteenth = "13"
        case fourteenth = "14"
        case fifteenth = "15"
        case sixteenth = "16"
        case none = "None"
        
        static let entries: [Grade] = [.prek, .k, .first, .second, .third, .fourth, .fifth, .sixth, .seventh, .eighth, .ninth, .tenth, .eleventh, .twelfth, .thirteenth, .fourteenth, .fifteenth, .sixteenth, .none]
    }
    
    enum Pronouns: String {
        case fae = "(F)Ae/(F)Aer/(F)aer/(F)aers/(F)aerself"
        case ey = "E/Ey/Em/Eir/Eirs/Eirself"
        case he = "He/Him/His/His/Himself"
        case per = "Per/Per/Pers/Pers/Perself"
        case she = "She/Her/Her/Hers/Herself"
        case they = "They/Them/Their/Theirs/Themself"
        case ve = "Ve/Ver/Vis/Vis/Verself"
        case xe = "Xe/Xem/Xyr/Xyrs/Xemself"
        case ze = "Ze/Zie/Hir/Hir/Hirs/Hirself"
        case other = "Other"
        
        static let entries: [Pronouns] = [.fae, .ey, .he, .per, .she, .they, .ve, .xe, .ze, .other]
    }
    
    /*
     NOTE: The race and ethnicity fields are specific for US forms for now. They may not be applicable for other countries but these will be placeholders for now
     */
    enum Race: String {
        case americanIndian = "American Indian or Alaska Native"
        case asian = "Asian"
        case blackAfricanAmerican = "Black or African American"
        case pacificIslander = "Native Hawaiian or Other Pacific Islander"
        case white = "White"
        case other = "Other"
        
        static let entries: [Race] = [.americanIndian, .asian, .blackAfricanAmerican, .pacificIslander, .white, .other]
    }
    
    var firstName = ""
    var preferredName = ""
    var middleName = ""
    var lastName = ""

    var pronouns = Pronouns.other
    var gender = Gender.other
    
    var birthday = Date()
    var age = Int()
    
    var organization = ""
    var grade = Grade.none
    
    var race1 = Race.other
    var race2 = Race.other
    var race3 = Race.other
    
    var ethnicity1 = Ethnicity.other
    var ethnicity2 = Ethnicity.other
    var ethnicity3 = Ethnicity.other
    
    var nativeLanguages = Language.other
    
    var specialistFirstName = ""
    var specialistLastName = ""
    var teacher_pcpFirstName = ""
    var teacher_pcpLastName = ""
    var room_department = ""
    
    var screeningLocationCountry = String()
    var screeningLocationState = String()
    var screeningLocationCity = ""
    
    var date = Date()
    
    var profilePicture = UIImage()
    
    enum testStatuses: String {
        case failed = "Failed"
        case passed = "Passed"
        case tbd = "TBD"
        
        static let entries: [testStatuses] = [.failed, .passed, .tbd]
    }
    
    var visionTestDate = Date()
    var visionTestResult = testStatuses.failed
    var visionTestExpiration = false
    
    var hearingTestDate = Date()
    var hearingTestResult = testStatuses.failed
    var hearingTestExpiration = false
    
    #warning("TODO fill out other fields below")
}

func checkTestExpired(testDate: Date) -> Bool {
    let testTimeElapsed = Calendar.current.dateComponents([.year], from: testDate, to: Date()).year ?? 0
    if testTimeElapsed > 3 {
        return true
    } else {
        return false
    }
}

struct ChartAndGraphModel: Identifiable {
    let id = UUID()
    let category: String
    let categoryPercentage: Int
    let color: Color
    
}



class SessionModel: ObservableObject {
    enum ScreeningSection: Int, Hashable {
        case meta
        case main
        case finished
        case subjectiveAssessment
        case report
        case advancedReport
    }
    
    let masterReports: Binding<[ScreeningReport]>!
    let showingScreening: Binding<Bool>!
    
    @Published var selectedMood = "Select Mood"
    @Published var selectedShirtColor = "Select Shirt Color"
    
    @Published var selectedCategory = "Large Object Manipulation"
    
    @Published var section: ScreeningSection! = .meta

    @Published var testConfig = ScreeningTestConfiguration()
    @Published var profile = ScreeningProfile();
    
    @Published var model: ScreeningModel!
    @Published var report: ScreeningReport!
    
    @Published var questionIndex = 0;
    
    @Published var correct = 0
    @Published var incorrect = 0
    @Published var skips = 0
    
    @Published var previousTestsHeader = ScreeningPreviousTestsHeader()
    
    @Published var observationImpressionText = NSAttributedString.empty
    
    @Published var additionalCommentsText = NSAttributedString.empty
    @Published var riskSummaryText = NSAttributedString.empty
    @Published var attentionSocialEmotionalFunctioningText = NSAttributedString.empty
    @Published var summaryOfConclusionsText = NSAttributedString.empty
    @Published var furtherTasksAndRecommendationsText = NSAttributedString.empty
    @Published var technologyDetailsText = NSAttributedString.empty
    
    
    // load and identify charts across configure report view and final report view.
    // all the charts are automatically selected but administrators can customize and choose to deselect
    
    @Published var totalScoreIsChecked = true
    @Published var strengthIsChecked = true
    @Published var unansweredQuestionsIsChecked = true
    @Published var barChartIsChecked = true
    @Published var scatterChartIsChecked = true
    @Published var pieChartIsChecked = true
    @Published var radarChartIsChecked = false
    @Published var allCategoriesIsChecked = true
    @Published var weakestChartIsChecked = true
   
    
    var activeQuestion: ScreeningQuestionDescriptor {
        return self.model.questions[self.questionIndex]
    }
   
    var activeReport: ScreeningQuestionReport {
        get {
            self.report.questionResults[self.questionIndex]
        }
        set {
            self.report.questionResults[self.questionIndex] = newValue;
        }
    }
    
    init(showingScreening: Binding<Bool>! = nil, masterReports: Binding<[ScreeningReport]>! = nil) {
        self.showingScreening = showingScreening;
        self.masterReports = masterReports;
    }
    
    func loadData(bundleName: String) {
        guard let file = Bundle.main.url(forResource: bundleName, withExtension: "json"),
              let data = try? Data(contentsOf: file) else {
            return
        }
        
        self.loadData(json: data);
    }
    
    func loadData(json: String) {
        guard let data = json.data(using: .utf8) else {
            return;
        }
        
        self.loadData(json: data);
    }
    
    func loadData(json: Data) {
        let encoder = JSONDecoder()
        guard let model = try? encoder.decode(ScreeningModel.self, from: json) else {
            return;
        }
        self.model = model
        self.report = ScreeningReport(test: self.testConfig, profile: self.profile, questionResults:  self.model.questions.enumerated().map({ScreeningQuestionReport(description: $1, index: $0, time: 0, prompts: 0, procedures: 0, score: false, notes: "", repeats: 0, correct: false, incorrect: false, skip: false)}), subjectiveAssessment: ScreeningSubjectiveAssessment());
        self.questionIndex = 0;
        self.correct = 0
        self.incorrect = 0
        self.skips = 0
        
        self.section = .main
    }
    
    //goes to next question OR goes to finished if no more exist
    func nextQuestion() {
        if (self.questionIndex < self.model.questions.count - 85) {
            self.questionIndex += 1
        } else {
            self.section = .finished;
        }
    }
    
    func previousQuestion() {
        if (self.questionIndex > 0) {
            self.questionIndex -= 1
        }
    }
}
