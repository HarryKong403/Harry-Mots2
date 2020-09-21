//
//  StatisticsReportViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/20/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import SVProgressHUD
import CoreData
import WebKit
import MessageUI

class StatisticsReportViewController: UIViewController, MFMailComposeViewControllerDelegate {
    
    // MARK: - Outlets
    @IBOutlet var mailBarButton: UIBarButtonItem!
    @IBOutlet var webView: WKWebView!
    
    // MARK: - properties
    var composer = StatisticsReportComposer()
    var model = StatisticsReportModel()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
    }
    
    // MARK: - Status Bar
    override var prefersStatusBarHidden: Bool {
        true
    }
}
