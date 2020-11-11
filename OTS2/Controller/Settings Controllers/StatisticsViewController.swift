//
//  StatisticsViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Eureka

class StatisticsViewController: FormViewController {
    
    // MARK: - Properties
    var full_name_Dic = Dictionary<String, (firstname: String, lastname: String)>()
    let data = [ScreeningData]()
    
    //MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()

        navigationItem.title = "Statistics Report Generator"
//        guard let data = ScreeningDataManager.instance.getData() else { return }
//        addCategory(data: data)
//        addSpan(data: data)
//        addTimePeriod(data: data)
//        addExclusiveDays(data: data)
//        addStudentsName(data: data)
//        addCliniciansName(data: data)
//        addTeachersName(data: data)
//        addLocation(data: data)
//        addAgeRange(data: data)
//        addGrade(data: data)
//        addNativeLanguage(data: data)
//        addEthnicity(data: data)
//        addGender(data: data)
//        addGraphGeneration(data: data)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        Auxiliary.showScrollableNotice(time: 1)
    }
    
    // MARK: - Actions
    @objc func multipleSelectorDone(item: UIBarButtonItem) {
        _ = navigationController?.popViewController(animated: true)
    }
    
    // MARK: - Navigation
    @IBAction func generateReport(sender: UIBarButtonItem) {
        
        let data = ScreeningDataManager.instance.getData()

        if data.isEmpty {
            Auxiliary.showMessage(title: "Error", body: "Recent screening data is needed to generate a report.")
        } else {
            performSegue(withIdentifier: "GenerateStatisticsReport", sender: nil)
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "GenerateStatisticsReport" {
            if let nextPage = segue.destination as? StatisticsReportViewController {
                if let row = form.rowBy(tag: "Span") as? SegmentedRow<String> {
                    nextPage.model.span = row.value!
                }
                
                setIncludeCategories(next: nextPage)
                setIncludeDays(next: nextPage)
                setScreeningDate(next: nextPage)
                setStudentNames(next: nextPage)
                setClinicianNames(next: nextPage)
                setTeacherNames(next: nextPage)
                setLocations(next: nextPage)
                setBirthdays(next: nextPage)
                setGrades(next: nextPage)
                setNativeLanguage(next: nextPage)
                setEthnicity(next: nextPage)
                setGender(next: nextPage)
                setGraphGeneration(next: nextPage)
            }
        }
    }
    
    
    // MARK: - Private functions
    private func setIncludeCategories(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Receptive & Expressive Language") as? ImageCheckRow<String> {

            next.model.include_receptive_expressive_language = row.value != nil ? true : false
        }

        if let row = form.rowBy(tag: "Grammatical Questions") as? ImageCheckRow<String> {

            next.model.include_grammatical_question = row.value != nil ? true : false
        }

        if let row = form.rowBy(tag: "Articulation Questions") as? ImageCheckRow<String> {

            next.model.include_articulation = row.value != nil ? true : false
        }
    }
    
    private func setIncludeDays(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Include Days") as? WeekDayRow {
            next.model.include_days = row.value!
        }
    }
    
    private func setScreeningDate(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Search all time period") as? SwitchRow {
            next.model.search_all_time_period = row.value!
        }

        if let row = form.rowBy(tag: "Earliest screening date") as? DateInlineRow {
            next.model.begin_time_period = row.value! as Date
        }

        if let row = form.rowBy(tag: "Latest screening date") as? DateInlineRow {
            next.model.end_time_period = row.value! as Date
        }
    }
    
    private func setStudentNames(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Search all names") as? SwitchRow {
            next.model.search_all_name = row.value!
        }

        if let row = form.rowBy(tag: "Student's name") as? MultipleSelectorRow<String> {
            for each in row.value! {
                if let name = full_name_Dic[each] {
                    next.model.names.append((name.firstname, name.lastname))
                }
            }
        }
    }
    
    private func setClinicianNames(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Search all clinician names") as? SwitchRow {
            next.model.search_all_clinicians_names = row.value!
        }

        if let row = form.rowBy(tag: "Clinician Name") as? MultipleSelectorRow<String> {
            for each in row.value! {
                next.model.clinician_names.append(each)
            }
        }
    }
    
    private func setTeacherNames(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Search all teacher names") as? SwitchRow {
            next.model.search_all_teacher_names = row.value!
        }

        if let row = form.rowBy(tag: "Teacher Names") as? MultipleSelectorRow<String> {
            for each in row.value! {
                next.model.teacher_names.append(each)
            }
        }
    }
    
    private func setLocations(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Search all locations") as? SwitchRow {
            next.model.search_all_locations = row.value!
        }

        if let row = form.rowBy(tag: "Locations") as? MultipleSelectorRow<String> {
            for each in row.value! {
                next.model.locations.append(each)
            }
        }
    }
    
    private func setBirthdays(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Search all ages") as? SwitchRow {
            next.model.search_all_date_of_birth = row.value!
        }

        if let row = form.rowBy(tag: "Earliest date of birth") as? DateInlineRow {
            next.model.begin_of_birth_date = row.value! as Date
        }

        if let row = form.rowBy(tag: "Latest date of birth") as? DateInlineRow {
            next.model.end_of_birth_date = row.value! as Date
        }
    }
    
    private func setGrades(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Search all grades") as? SwitchRow {
            next.model.search_all_grades = row.value!
        }

        if let row = form.rowBy(tag: "Grade") as? MultipleSelectorRow<String> {
            for each in row.value! {
                next.model.grades.append(each)
            }
        }
    }
    
    
    private func setNativeLanguage(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Search all languages") as? SwitchRow {
            next.model.search_all_native_language = row.value!
        }

        if let row = form.rowBy(tag: "Native Language") as? MultipleSelectorRow<String> {
            for each in row.value! {
                next.model.native_languages.append(each)
            }
        }
    }
    
    
    private func setEthnicity(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Search all ethnicity") as? SwitchRow {
            next.model.search_all_ethnicities = row.value!
        }

        if let row = form.rowBy(tag: "Ethnicity") as? MultipleSelectorRow<String> {
            for each in row.value! {
                next.model.ethnicities.append(each)
            }
        }
    }
    
    
    private func setGender(next: StatisticsReportViewController) {
        if let row = form.rowBy(tag: "Male") as? ImageCheckRow<String> {

            next.model.include_male = row.value != nil ? true : false
        }

        if let row = form.rowBy(tag: "Female") as? ImageCheckRow<String> {

            next.model.include_female = row.value != nil ? true : false
        }

        if let row = form.rowBy(tag: "Other") as? ImageCheckRow<String> {

            next.model.include_other = row.value != nil ? true : false
        }
    }

    private func setGraphGeneration(next: StatisticsReportViewController) {

        GraphTitles.sort()
        let graphs = GraphTitles.graphs
        for (key, _) in graphs {
            if let row = form.rowBy(tag: key) as? ImageCheckRow<String> {

                if let graph_id = GraphTitles.original[key]
                {
                    next.model.graph_generation[graph_id] = row.value != nil ? true : false
                }
                
            }
        }
    }

    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }

}
