//
//  ProfileTableViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/25/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI

class ProfileTableViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
    }
    
    fileprivate func setupUI() {
        let profileContentView = UIHostingController(rootView: ProfileContentView())
        addChild(profileContentView)
        view.addSubview(profileContentView.view)
        profileContentView.view.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            profileContentView.view.topAnchor.constraint(equalTo: view.topAnchor),
            profileContentView.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            profileContentView.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            profileContentView.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        profileContentView.didMove(toParent: self)
    }
}
