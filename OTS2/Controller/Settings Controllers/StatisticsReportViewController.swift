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
        showHUD()
    }
    
    
    func createInvoiceAsHTML() {
//        if let invoiceHTML = composer.renderInvoice(model: model) {
//            webView.loadHTMLString(invoiceHTML, baseURL: URL(fileURLWithPath: Bundle.main.bundlePath))
//            //            HTMLContent = invoiceHTML
//        }
    }
    
    func dispatch_async_main(block: @escaping () -> ()) {

        DispatchQueue.main.async(execute: block)
    }

    func dispatch_async_global(block: @escaping () -> ()) {

        DispatchQueue.global().async(execute: block)
    }
    
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        switch result.rawValue {
        case MFMailComposeResult.cancelled.rawValue:
            print("Email Send Cancelled")
            break
        case MFMailComposeResult.saved.rawValue:
            print("Email Saved as a Draft")
            break
        case MFMailComposeResult.sent.rawValue:
            print("Email Sent Successfully")
            break
        case MFMailComposeResult.failed.rawValue:
            print("Email Send Failed")
            break
        default:
            break
        }
        
        self.dismiss(animated: true, completion: nil)
    }
    
    func showHUD() {
        SVProgressHUD.show(withStatus: "Generating report")
        dispatch_async_global { //  (Background thread)
            self.createInvoiceAsHTML()
            self.dispatch_async_main { //  (Main thread)
                SVProgressHUD.dismiss()
                Auxiliary.showScrollableNotice(time: 1)
            }
        }
    }

    @IBAction func sendMail(_ sender: UIBarButtonItem) {
        
//        composer.exportHTMLContentToPDF(webView: webView)
        
        if MFMailComposeViewController.canSendMail() {
            let mailComposeViewController = MFMailComposeViewController()
            mailComposeViewController.mailComposeDelegate = self
            
            mailComposeViewController.setSubject("Report")
            
            let pdfUrl = URL(fileURLWithPath: composer.pdf_filename)
            do {
                let pdfData = try Data(contentsOf: pdfUrl)
                mailComposeViewController.addAttachmentData(pdfData, mimeType: "application/pdf", fileName: "Report")
                present(mailComposeViewController, animated: true, completion: nil)
            }
            catch {
                Auxiliary.showMessage(title: "PDF Generation Error", body: "Failed to generate PDF Data.")
            }
   
        } else {
            Auxiliary.showMessage(title: "Error", body: "Your current device is not configured for sending email.")
            print("MFMailComposeViewController.canSendMail() will always return false if performed on a simulator")
        }
        
    }
    
    
    // MARK: - Status Bar
    override var prefersStatusBarHidden: Bool {
        true
    }
}
