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
    var hints: Int
    var score: Bool
    var notes: String
   
    var videoURL: NSURL?
    var photo: UIImage?
}

struct ScreeningQuestionDescriptor: Codable {
    let id: String
    let prompt: String
    let category: String
    let subCategory: String
    let hint: String
    
    let helpers: [String]
    
    let image: String //image id
    let maxTime: TimeInterval
}

struct ScreeningSubjectiveQuestion {
    let title: String
    var answer: Float
    var notApplicable: Bool = false
}

struct ScreeningSubjectiveAssesment {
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

struct ScreeningReport: Identifiable, Hashable {
    var id: String {
        databaseID
    }
    
    let databaseID: String = UUID().uuidString
    
    let test: ScreeningTestConfiguration;
    let profile: ScreeningProfile
    
    var questionResults: [ScreeningQuestionReport]
    var subjectiveAssesment: ScreeningSubjectiveAssesment
    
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
    
    enum AgeRange: String {
        case twoToThree  = "2 to 3 years"
        case fourToFive  = "4 to 5 years"
        case sixToSeven  = "6 to 7 years"
        case eightToNine = "8 to 9 years"
        case tenPlus     = "10+ years"
        
        static let entries: [AgeRange] = [.twoToThree, .fourToFive, .sixToSeven, .eightToNine, .tenPlus]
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
    enum Categories: String {
        case bodyParts     = "Semantics: Body Parts"
        case categories    = "Semantics: Categories"
        case comprehension = "Function and Question Comprehension"
        case prepositions  = "Prepositions"
        case associations  = "Category Associations"
        
        static let entries: [Categories] = [.bodyParts, .categories, .comprehension, .prepositions, .associations]
    }
    
    var ageRange: AgeRange = .twoToThree;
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
        case fae = "(F)Ae/(F)Aer"
        case ey = "E/Ey/Em"
        case he = "He/Him"
        case per = "Per/Per"
        case she = "She/Her"
        case they = "They/Them"
        case ve = "Ve/Ver"
        case xe = "Xe/Xem"
        case ze = "Ze/Zie/Hir"
        case other = "Other"
        
        static let entries: [Pronouns] = [.fae, .ey, .he, .per, .she, .they, .ve, .xe, .ze, .other]
    }
    
    enum USStates: String {
        case AK = "AK"
        case AL = "AL"
        case AR = "AR"
        case AS = "AS"
        case AZ = "AZ"
        case CA = "CA"
        case CO = "CO"
        case CT = "CT"
        case DC = "DC"
        case DE = "DE"
        case FL = "FL"
        case GA = "GA"
        case GU = "GU"
        case HI = "HI"
        case IA = "IA"
        case ID = "ID"
        case IL = "IL"
        case IN = "IN"
        case KS = "KS"
        case KY = "KY"
        case LA = "LA"
        case MA = "MA"
        case MD = "MD"
        case ME = "ME"
        case MI = "MI"
        case MN = "MN"
        case MO = "MO"
        case MS = "MS"
        case MT = "MT"
        case NC = "NC"
        case ND = "ND"
        case NE = "NE"
        case NH = "NH"
        case NJ = "NJ"
        case NM = "NM"
        case NV = "NV"
        case NY = "NY"
        case OH = "OH"
        case OK = "OK"
        case OR = "OR"
        case PA = "PA"
        case PR = "PR"
        case RI = "RI"
        case SC = "SC"
        case SD = "SD"
        case TN = "TN"
        case TX = "TX"
        case UT = "UT"
        case VA = "VA"
        case VI = "VI"
        case VT = "VT"
        case WA = "WA"
        case WI = "WI"
        case WV = "WV"
        case WY = "WY"
        case other = "Other"

        static let entries: [USStates] = [.AK, .AL, .AR, .AS, .AZ, .CA, .CO, .CT, .DC, .DE, .FL, .GA, .GU, .HI, .IA, .ID, .IL, .IN, .KS, .KY, .LA, .MA, .MD, .ME, .MI, .MN, .MO, .MS, .MT, .NC, .ND, .NE, .NH, .NJ, .NM, .NV, .NY, .OH, .OK, .OR, .PA, .PR, .RI, .SC, .SD, .TN, .TX, .UT, .VA, .VI, .VT, .WA, .WI, .WV, .WY, .other]
    }
    
    var firstName = ""
    var preferredName = ""
    var middleName = ""
    var lastName = ""

    var pronouns = Pronouns.other
    var gender = Gender.other
    
    var birthday = Date()
    var age = Int()
    
    var school = ""
    var grade = Grade.none
    
    var race = ""
    var ethnicity = ""
    
    var nativeLanguages = ""
    
    var specialistFirstName = ""
    var specialistLastName = ""
    var teacher_pcpFirstName = ""
    var teacher_pcpLastName = ""
    
    var screeningLocationCountry = String()
    var screeningLocationState = USStates.other
    var screeningLocationCity = ""
    
    var date = Date()
    
    #warning("TODO fill out other fields below")
}

class ScreeningSession: ObservableObject {
    
    enum ScreeningSection: Int, Hashable {
        case meta
        case main
        case finished
        case subjectiveAssesment
        case report
        case advancedReport
    }
    
    let masterReports: Binding<[ScreeningReport]>!
    let showingScreening: Binding<Bool>!
    
    @Published var section: ScreeningSection! = .meta

    @Published var testConfig = ScreeningTestConfiguration()
    @Published var profile = ScreeningProfile();
    
    @Published var model: ScreeningModel!
    @Published var report: ScreeningReport!
    
    @Published var questionIndex = 0;
    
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
        self.report = ScreeningReport(test: self.testConfig, profile: self.profile, questionResults:  self.model.questions.enumerated().map({ScreeningQuestionReport(description: $1, index: $0, time: 0, hints: 0, score: false, notes: "")}), subjectiveAssesment: ScreeningSubjectiveAssesment());
        self.questionIndex = 0;
        
        self.section = .main
    }
    
    //goes to next question OR goes to finished if no more exist
    func nextQuestion() {
        if (self.questionIndex < self.model.questions.count - 1) {
            self.questionIndex += 1
        } else {
            self.section = .finished;
        }
    }
}
