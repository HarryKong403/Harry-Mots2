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
    let data = ScreeningDataManager.instance.getData()
    
    //MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()

        navigationItem.title = "Statistics Report Generator"
        
        addCategory(data: data)
        addSpan(data: data)
        addTimePeriod(data: data)
        addExclusiveDays(data: data)
        addStudentsName(data: data)
        addCliniciansName(data: data)
        addTeachersName(data: data)
        addLocation(data: data)
        addAgeRange(data: data)
        addGrade(data: data)
        addNativeLanguage(data: data)
        addEthnicity(data: data)
        addGender(data: data)
        addGraphGeneration(data: data)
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
        if data.isEmpty {
            Auxiliary.showMessage(title: "Error", body: "Recent screening data is needed to generate a report.")
        } else {
            performSegue(withIdentifier: "GenerateStatisticsReport", sender: nil)
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "GenerateStatisticsReport" {
            if let nextPage = segue.destination as? StatisticsReportViewController {
                
            }
        }
    }

    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }

}
