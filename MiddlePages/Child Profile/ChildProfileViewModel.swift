//
//  ChildProfileViewModel.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 11/9/21.
//

import Foundation
import SwiftUI

class ChildProfileViewModel: ObservableObject {
    
    @Published var specialistFname:String = ""
    @Published var specialistLname:String = ""
    @Published var primaryFname:String = ""
    @Published var primaryLname:String = ""
    @Published var primaryEmailid:String = ""
    @Published var caretaker1Fname:String = ""
    @Published var caretaker1Lname:String = ""
    @Published var caretaker1Emailid:String = ""
    @Published var caretaker2Fname:String = ""
    @Published var caretaker2Lname:String = ""
    @Published var caretaker2Emailid:String = ""
    @Published var screenLocations:String = ""
    @Published var GroupName:String = ""
    @Published var ageInterval = ""
    
    @Published var childFirstName:String = ""
    @Published var childMiddleName:String = ""
    @Published var childlastName:String = ""
    
    @Published var Screendate = Date()
    @Published var Birthdate = Date()
    @Published var Visiondate = Date()
    @Published var Heardate = Date()
    
    @Published var selectedAge = 0
    @Published var selectedLanguage = 0
    @Published var selectedEthnicity = 0
    
    @Published var visionPassFail = 0
    @Published var hearingPassFail = 0
    @Published var childGender = 0
    
    @Published var screeningStarted = false
    
    var ageImage: String = ""
    var timeLimitImage: String = ""
    
    func change() {
        self.objectWillChange.send()
    }
}

extension ChildProfileViewModel: Hashable {
    public func hash(into hasher: inout Hasher) {
            hasher.combine(ObjectIdentifier(self))
       }
}

extension ChildProfileViewModel: Equatable {
    public static func ==(lhs: ChildProfileViewModel, rhs: ChildProfileViewModel) -> Bool {
            return ObjectIdentifier(lhs) == ObjectIdentifier(rhs)
        }
}

