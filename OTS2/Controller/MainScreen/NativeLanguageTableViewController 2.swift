//
//  NativeLanguageTableViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/29/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class NativeLanguageTableViewController: UITableViewController {
    
    let languages = [
        "English",
        "Spanish",
        "French",
        "German",
        "Chinese - Standard Mandarin",
        "Chinese - Cantonese",
        "Chinese - Taiwanese",
        "Chinese - Taishanese",
        "Tagalog",
        "Vietnamese",
        "Italian",
        "Arabic",
        "Cherokee",
        "Dutch",
        "Finnish",
        "Russian",
        "Hebrew",
        "Ilocano",
        "Malayalam",
        "Kannada",
        "Tamil",
        "Telugu",
        "Gujarati",
        "Hindi",
        "Urdu",
        "Bengali",
        "Punjabi",
        "Marathi",
        "Irish",
        "Khmer (Cambodian)",
        "Polish",
        "Portuguese",
        "Swedish",
        "Welsh",
        "Yiddish",
        "Nepali",
        "Turkish",

        "Norwegian",
        "Danish",
        "Ukrainian",
        "Hungarian",
        "Romanian",
        "Czech",
        "Lithuanian",
        "Bulgarian",
        "Estonian",

        "Korean",
        "Japanese",

        "Other",
        "Persian",
        "Greek",
        "Serbo-Croatian",
        "Armenian",
        "Hmong",
        "Navajo",
        "Thai",
        "Laotian"]

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "LanguageCell")
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return languages.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LanguageCell", for: indexPath)

        cell.textLabel?.text = languages[indexPath.row]

        return cell
    }

   
}
