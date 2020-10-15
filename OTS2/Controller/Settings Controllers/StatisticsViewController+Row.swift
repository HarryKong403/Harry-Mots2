//
//  StatisticsViewController+Row.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Eureka
import SwifterSwift


//extension StatisticsViewController {
//    
//    func addCategory(data: [ScreeningData]) {
//        let categories = ["Receptive & Expressive Language", "Grammatical Questions", "Articulation Questions"]
//
//        
//        form +++ SelectableSection<ImageCheckRow<String>>() { section in
//            section.header = HeaderFooterView(title: "Include categories")
//        }
//        
//        //        form +++ SelectableSection<ImageCheckRow<String>, String>("Include categories", selectionType: .MultipleSelection)
//        for option in categories {
//            form.last! <<< ImageCheckRow<String>(option) { lrow in
//                lrow.title = option
//                lrow.selectableValue = option
//                lrow.value = ""
//            }.cellSetup { cell, _ in
//                if let selectedIamge = UIImage(named: "selectedRectangle")?.withTintColor(.black, renderingMode: .alwaysTemplate), let unselectedImage = UIImage(named: "unselectedRectangle")?.withTintColor(.black, renderingMode: .alwaysTemplate) {
//                    cell.trueImage = selectedIamge
//                    cell.falseImage = unselectedImage
//                }
//            }
//        }
//    }
//
//
//    func addSpan(data: [ScreeningData]) {
//        form +++ Section("Span")
//
//            <<< SegmentedRow<String>("Span") {
//                $0.title = $0.tag
//                $0.options = ["Daily", "Weekly", "Monthly", "Quarterly", "Annual"]
//                $0.value = "Daily"
//        }
//    }
//
//
//    func addTimePeriod(data: [ScreeningData]) {
//
//        let dates = data.map { $0.screening_date }
//        let earliest_screening_dates = dates.min{ a, b in return a! < b! }
//        let latest_screening_dates = dates.max{ a, b in return a! < b! }
//
//        form +++ Section("Time period")
//
//            <<< SwitchRow("Search all time period") {
//                $0.title = $0.tag
//                $0.value = true
//            }
//
//            <<< DateInlineRow("Earliest screening date") {
//                $0.title = $0.tag
//                $0.value = earliest_screening_dates ?? Date() as Date?
//                $0.minimumDate = earliest_screening_dates ?? Date() as Date?
//                $0.maximumDate = latest_screening_dates ?? Date() as Date?
//                $0.hidden = .function(["Search all time period"], { form -> Bool in
//                    let row: RowOf<Bool>! = form.rowBy(tag: "Search all time period")
//                    return !(row.value ?? false == false)
//                })}
//
//            <<< DateInlineRow("Latest screening date") {
//                $0.title = $0.tag
//                $0.value = latest_screening_dates ?? Date() as Date?
//                $0.minimumDate = earliest_screening_dates ?? Date() as Date?
//                $0.maximumDate = latest_screening_dates ?? Date() as Date?
//                $0.hidden = .function(["Search all time period"], { form -> Bool in
//                    let row: RowOf<Bool>! = form.rowBy(tag: "Search all time period")
//                    return !(row.value ?? false == false)
//                })}
//    }
//
//
//
//    func addExclusiveDays(data: [ScreeningData]) {
//        form +++ Section("Exclude days")
//
//            <<< WeekDayRow("Include Days") {
//                $0.value = [.monday, .tuesday, .wednesday, .thursday, .friday]
//                
//        }
//    }
//
//
//
//
//    func addStudentsName(data: [ScreeningData]) {
//        var full_name = Set<String>()
//
//        data.filter { $0.student_name.isEmpty && !$0.family_name.isEmpty }.forEach {
//            // Blank only the first name, enter only the last name
//            let name = $0.family_name
//            full_name.insert(name)
//            full_name_Dic[name] = (firstname: "", lastname: name)
//        }
//
//        data.filter { !$0.student_name.isEmpty && $0.family_name.isEmpty }.forEach {
//            // Leave the last name blank, enter only the first name
//            let name = $0.student_name
//            full_name.insert(name)
//            full_name_Dic[name] = (firstname: name, lastname: "")
//        }
//
//        data.filter { !$0.student_name.isEmpty && !$0.family_name.isEmpty }.forEach {
//            // There are both
//            let name = "\($0.student_name) \($0.family_name)"
//            full_name.insert(name)
//            full_name_Dic[name] = (firstname: $0.student_name, lastname: $0.family_name) 
//        }
//
//        form +++ Section("Student's name")
//
//            <<< SwitchRow("Search all names") {
//                $0.title = $0.tag
//                $0.value = true
//            }
//
//            <<< MultipleSelectorRow<String>("Student's name") {
//                $0.title = $0.tag
//                $0.options = Array(full_name).sorted { $0 < $1 }
//                $0.value = []
//                $0.hidden = .function(["Search all names"], { form -> Bool in
//                    let row: RowOf<Bool>! = form.rowBy(tag: "Search all names")
//                    return !(row.value ?? false == false)
//                })
//                }.onPresent { from, to in
//                    to.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .done, target: from, action: #selector(self.multipleSelectorDone(item:)))}
//    }
//
//
//
//
//    func addCliniciansName(data: [ScreeningData]) {
//        var clinician_name = Set<String>()
//        for each in data {
//            if !each.specialist_name.isEmpty {
//                clinician_name.insert(each.specialist_name)
//            }
//        }
//
//        form +++ Section("Clinician's Name")
//
//            <<< SwitchRow("Search all clinician names") {
//                $0.title = $0.tag
//                $0.value = true
//            }
//
//            <<< MultipleSelectorRow<String>("Clinician Name") {
//                $0.title = $0.tag
//                $0.options = Array(clinician_name).sorted { $0 < $1 }
//                $0.value = []
//                $0.hidden = .function(["Search all clinician names"], { form -> Bool in
//                    let row: RowOf<Bool>! = form.rowBy(tag: "Search all clinician names")
//                    return !(row.value ?? false == false)
//                })
//
//                }
//                .onPresent { from, to in
//                    to.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .done, target: from, action: #selector(self.multipleSelectorDone(item:)))}
//    }
//
//
//
//    func addTeachersName(data: [ScreeningData]) {
//        var teacher_name = Set<String>()
//        for each in data {
//            if !each.teachers_name.isEmpty {
//                teacher_name.insert(each.teachers_name)
//            }
//        }
//
//        form +++ Section("Teacher's Name")
//
//            <<< SwitchRow("Search all teacher names") {
//                $0.title = $0.tag
//                $0.value = true
//            }
//
//            <<< MultipleSelectorRow<String>("Teacher Names") {
//                $0.title = $0.tag
//                $0.options = Array(teacher_name).sorted()
//                $0.value = []
//                $0.hidden = .function(["Search all teacher names"], { form -> Bool in
//                    let row: RowOf<Bool>! = form.rowBy(tag: "Search all teacher names")
//                    return !(row.value ?? false == false)
//                })
//                }
//                .onPresent { from, to in
//                    to.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .done, target: from, action: #selector(self.multipleSelectorDone(item:)))}
//
//    }
//
//
//
//
//    func addLocation(data: [ScreeningData]) {
//        var location_name = Set<String>()
//        for each in data {
//            if !each.room.isEmpty {
//                location_name.insert(each.room)
//            }
//        }
//
//        form +++ Section("Location")
//
//            <<< SwitchRow("Search all locations") {
//                $0.title = $0.tag
//                $0.value = true
//            }
//
//            <<< MultipleSelectorRow<String>("Locations") {
//                $0.title = $0.tag
//                $0.options = Array(location_name).sorted()
//                $0.value = []
//                $0.hidden = .function(["Search all locations"], { form -> Bool in
//                    let row: RowOf<Bool>! = form.rowBy(tag: "Search all locations")
//                    return !(row.value ?? false == false)
//                })
//
//                }
//                .onPresent { from, to in
//                    to.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .done, target: from, action: #selector(self.multipleSelectorDone(item:)))}
//
//    }
//
//
//
//
//    func addAgeRange(data: [ScreeningData]) {
//        
//        var earliest_date_of_birth = Date(year: 9999, month: 1, day: 1)
//        for each in data {
//            if each.date_of_birth! < earliest_date_of_birth! {
//                earliest_date_of_birth = each.date_of_birth
//            }
//        }
//
//
//        var latest_date_of_birth = Date(year: 0, month: 1, day: 1)
//        for each in data {
//            if each.date_of_birth! > latest_date_of_birth! {
//                latest_date_of_birth = each.date_of_birth
//            }
//        }
//
//        form +++ Section("Age Range")
//
//            <<< SwitchRow("Search all ages") {
//                $0.title = $0.tag
//                $0.value = true
//            }
//
//            <<< DateInlineRow("Earliest date of birth") {
//                $0.title = $0.tag
//                $0.value = earliest_date_of_birth
//                $0.minimumDate = earliest_date_of_birth
//                $0.maximumDate = latest_date_of_birth
//                $0.hidden = .function(["Search all ages"], { form -> Bool in
//                    let row: RowOf<Bool>! = form.rowBy(tag: "Search all ages")
//                    return !(row.value ?? false == false)
//                })
//
//                }
//            <<< DateInlineRow("Latest date of birth") {
//                $0.title = $0.tag
//                $0.value = latest_date_of_birth
//                $0.minimumDate = earliest_date_of_birth
//                $0.maximumDate = latest_date_of_birth
//                $0.hidden = .function(["Search all ages"], { form -> Bool in
//                    let row: RowOf<Bool>! = form.rowBy(tag: "Search all ages")
//                    return !(row.value ?? false == false)
//                })
//
//        }
//    }
//
//
//
//    func addGrade(data: [ScreeningData]) {
//        var grade = Set<String>()
//        for each in data {
//            if !each.grade.isEmpty {
//                grade.insert(each.grade)
//            }
//        }
//
//        form +++ Section("Grade")
//
//            <<< SwitchRow("Search all grades") {
//                $0.title = $0.tag
//                $0.value = true
//            }
//
//            <<< MultipleSelectorRow<String>("Grade") {
//                $0.title = $0.tag
//                $0.options = Array(grade).sorted()
//                $0.value = []
//                $0.hidden = .function(["Search all grades"], { form -> Bool in
//                    let row: RowOf<Bool>! = form.rowBy(tag: "Search all grades")
//                    return !(row.value ?? false == false)
//                })
//
//                }
//            .onPresent { from, to in
//                to.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .done, target: from, action: #selector(self.multipleSelectorDone(item:)))}
//
//    }
//
//
//
//
//
//
//
//    func addNativeLanguage(data: [ScreeningData]) {
//        var native_languages = Set<String>()
//        for each in data {
//            if !each.native_language.isEmpty {
//                native_languages.insert(each.native_language)
//            }
//        }
//
//        form +++ Section("Native Language")
//
//            <<< SwitchRow("Search all languages") {
//                $0.title = $0.tag
//                $0.value = true
//            }
//
//            <<< MultipleSelectorRow<String>("Native Language") {
//                $0.title = $0.tag
//                $0.options = Array(native_languages).sorted()
//                $0.value = []
//                $0.hidden = .function(["Search all languages"], { form -> Bool in
//                    let row: RowOf<Bool>! = form.rowBy(tag: "Search all languages")
//                    return !(row.value ?? false == false)
//                })
//
//                }
//                .onPresent { from, to in
//                    to.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .done, target: from, action: #selector(self.multipleSelectorDone(item:)))}
//
//    }
//
//
//
//
//
//    func addEthnicity(data: [ScreeningData]) {
//        var ethnicity = Set<String>()
//        for each in data {
//            if !each.enthnicity.isEmpty {
//                ethnicity.insert(each.enthnicity)
//            }
//        }
//
//        form +++ Section("Ethnicity")
//
//            <<< SwitchRow("Search all ethnicity") {
//                $0.title = $0.tag
//                $0.value = true
//            }
//
//            <<< MultipleSelectorRow<String>("Ethnicity") {
//                $0.title = $0.tag
//                $0.options = Array(ethnicity).sorted()
//                $0.value = []
//                $0.hidden = .function(["Search all ethnicity"], { form -> Bool in
//                    let row: RowOf<Bool>! = form.rowBy(tag: "Search all ethnicity")
//                    return !(row.value ?? false == false)
//                })
//
//                }
//                .onPresent { from, to in
//                    to.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .done, target: from, action: #selector(self.multipleSelectorDone(item:)))}
//    }
//
//
//    func addGender(data: [ScreeningData]) {
//        let categories = ["Male", "Female", "Other"]
//
//        form +++ SelectableSection<ImageCheckRow<String>>("Gender", selectionType: .multipleSelection)
//        for option in categories {
//            form.last! <<< ImageCheckRow<String>(option) { lrow in
//                lrow.title = option
//                lrow.selectableValue = option
//                lrow.value = ""
//                }.cellSetup { cell, _ in
//                    
//                    if let selected = UIImage(named: "selectedRectangle"), let unselected = UIImage(named: "unselectedRectangle")
//                    {
//                        cell.trueImage = selected
//                        cell.falseImage = unselected
//                    }
//            }
//        }
//    }
//
//
//
//
//    func addGraphGeneration(data: [ScreeningData]) {
//       
//        form +++ SelectableSection<ImageCheckRow<String>>("GraphGeneration", selectionType: .multipleSelection) <<< LabelRow { row in
//            row.title = "Warning: Selecting too many graphs below at once may slow down or make the app crash"
//            row.cell.backgroundColor = UIColor(red:0.92, green:0.92, blue:0.95, alpha:1.0)
//            row.cell.textLabel?.numberOfLines = 0
//            row.cell.textLabel?.textColor = UIColor.systemRed
//            row.cell.tintColor = UIColor.systemRed
//            }.cellUpdate({ (cell, row) in
//                cell.textLabel?.textColor = .red
//            })
//        
//        GraphTitles.sort()
//        let graphs = GraphTitles.getArray()
//
//        for graph in graphs {
//            
//            form.last! <<< ImageCheckRow<String>(graph.key) {
//                
//                
//                lrow in
//                
//                lrow.title = "Graph \(graph.value). \(graph.key)"
//                lrow.selectableValue = "Graph \(graph.value). \(graph.key)"
//                lrow.value = GraphGenerationPreference().value[graph.key]
//                }.cellSetup { cell, _ in
//                    if let selected = UIImage(named: "selectedRectangle"), let unselected = UIImage(named: "unselectedRectangle")
//                    {
//                        cell.trueImage = selected
//                        cell.falseImage = unselected
//                    }
//                }.onChange {row in
//                    GraphGenerationPreference().value[graph.key] = row.value
//            }
//        }
//
//    }
//
//}
