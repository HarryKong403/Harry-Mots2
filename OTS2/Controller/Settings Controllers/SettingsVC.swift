//
//  SettingsVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/23/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//


import SwiftUI

class SettingsVC: UIViewController {
    
    let settingsContentVC = UIHostingController(rootView: SettingsCV())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupSettingsCV()
    }
    
    // MARK: Setup View
    fileprivate func setupSettingsCV() {
        
        addChild(settingsContentVC)
        view.addSubview(settingsContentVC.view)
        settingsContentVC.didMove(toParent: self)
        
        settingsContentVC.view.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            settingsContentVC.view.topAnchor.constraint(equalTo: view.topAnchor),
            settingsContentVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            settingsContentVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            settingsContentVC.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    @IBAction func didPressedExit(_sender: Any) {
        dismiss(animated: true, completion: nil)
    }
}

