//
//  NewScreeningModel.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 10/7/21.
//

import Foundation

public class RecentScreenings: ObservableObject {
    // TODO: get from model
    @Published var screenings = [Screening]()
    @Published var screeningSelected: Screening? = nil
    @Published var curProfile: ChildProfileViewModel? = nil
    
//    private var screeningCount = 0
//    private var dateFormatter = DateFormatter()
    
//    func createNewScreening(firstName: String, lastName: String, dateOfBirth: Date, screeningDate: Date, age:Int, timeLimitImage: String, ageImage: String) {
////        screeningCount += 1
////        dateFormatter.dateFormat = "MM dd, yyyy"
////        let date = dateFormatter.date(from: dateOfBirth)
//        var newScreening = Screening(firstName: firstName, lastName: lastName, dateOfBirth: dateOfBirth, screeningDate: screeningDate, age: age, timeLimitImage: timeLimitImage, ageImage: ageImage, sameChildScreenings: nil)
//        if let index = screenings.firstIndex(where: {$0 == newScreening}) {
//            var temp = screenings.remove(at: index)
//            newScreening.sameChildScreenings = temp.sameChildScreenings
//            temp.sameChildScreenings = nil
//            temp.isParent = false
//            if newScreening.sameChildScreenings == nil {
//                newScreening.sameChildScreenings = [Screening]()
//            }
//            newScreening.sameChildScreenings?.insert(temp, at: 0)
//        }
//        screenings.insert(newScreening, at: 0)
//    }
    
    func createNewScreening(profileData: ChildProfileViewModel) {
//        screeningCount += 1
//        dateFormatter.dateFormat = "MM dd, yyyy"
//        let date = dateFormatter.date(from: dateOfBirth)
        var newScreening = Screening(info: profileData)
        if let index = screenings.firstIndex(where: {$0 == newScreening}) {
            var temp = screenings.remove(at: index)
            newScreening.sameChildScreenings = temp.sameChildScreenings
            temp.sameChildScreenings = nil
            temp.isParent = false
            if newScreening.sameChildScreenings == nil {
                newScreening.sameChildScreenings = [Screening]()
            }
            newScreening.sameChildScreenings?.insert(temp, at: 0)
        }
        screenings.insert(newScreening, at: 0)
    }
    
    func validateChildScreenings() {
//        let oldScreenings = screenings
        for screening in screenings {
            if !alreadyMoved(screening) {
                let oldChildren = screening.sameChildScreenings ?? [Screening]()
                screenings.removeAll(where: { $0.id == screening.id } )
                for child in oldChildren.reversed() {
                    createNewScreening(profileData: child.info)
                }
                createNewScreening(profileData: screening.info)
            }
//            else {
//                screenings.removeAll(where: { $0.id == screening.id } )
//            }
        }
    }
    
    private func alreadyMoved(_ screening: Screening) -> Bool {
        for s in screenings {
            if s.sameChildScreenings?.contains(screening) ?? false && screening == s {
                return true
            }
        }
        return false
    }
}

struct ScreeningInfo: Hashable {
    var firstName: String = ""
    var lastName: String = ""
    var dateOfBirth: Date = Date()
    var screeningDate: Date = Date()
    var age: Int = 0
    var timeLimitImage: String = ""
    var ageImage: String = ""
   
    var specialistFname:String = ""
    var specialistLname:String = ""
    var primaryFname:String = ""
    var primaryLname:String = ""
    var primaryEmailid:String = ""
    var caretaker1Fname:String = ""
    var caretaker1Lname:String = ""
    var caretaker1Emailid:String = ""
    var caretaker2Fname:String = ""
    var caretaker2Lname:String = ""
    var caretaker2Emailid:String = ""
    var screenLocations:String = ""
    var GroupName:String = ""
    var ageInterval = ""
    var childFirstName:String = ""
    var childMiddleName:String = ""
    var childlastName:String = ""
    
    var Visiondate = Date()
    var Heardate = Date()
}

struct Screening: Identifiable, Hashable, Equatable {
//    var firstName: String = ""
//    var lastName: String = ""
//    var dateOfBirth: Date = Date()
//    var screeningDate: Date = Date()
//    var age: Int = 0
//    var timeLimitImage: String = ""
//    var ageImage: String = ""
//    var info: ScreeningInfo
    var sameChildScreenings: [Screening]?
    var isParent = true
    var info: ChildProfileViewModel
    var id = UUID()
    
    static func == (lhs: Screening, rhs: Screening) -> Bool {
            return
                lhs.info.childFirstName == rhs.info.childFirstName &&
                lhs.info.childlastName == rhs.info.childlastName &&
                Calendar.current.isDate(lhs.info.Birthdate, equalTo: rhs.info.Birthdate, toGranularity: .year) &&
                lhs.info.timeLimitImage == rhs.info.timeLimitImage &&
                lhs.info.ageImage == rhs.info.ageImage
    }
    
//    mutating func removeMismatchChildScreenings () -> [Screening]? {
//        if isParent {
//            let mismatch = self.sameChildScreenings?.filter({ self != $0} )
//            self.sameChildScreenings?.removeAll(where: { self != $0 })
//            return mismatch
//        }
//        return nil
//    }
}
