//
//  ResultVC+ mail.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/28/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import MessageUI

extension ResultViewController {
    
    func convertToBase64PNG(view: UIView) -> String {
        return convertToPNG(view).base64EncodedString(options: NSData.Base64EncodingOptions(rawValue: 0))
    }
    
    func convertToPNG(_ view: UIView) -> NSData {
        
        UIGraphicsBeginImageContextWithOptions(view.frame.size, false, 0.0)
        guard let context: CGContext = UIGraphicsGetCurrentContext() else { return NSData()  }
        view.layer.render(in: context)
        guard let image = UIGraphicsGetImageFromCurrentImageContext() else { return NSData() }
        UIGraphicsEndImageContext()
        guard let pngData = image.pngData() else { return NSData() }
        
        return pngData as NSData
    }
    
    func html_prepare(html_name: String) -> (html: String, mailController: MFMailComposeViewController?) {
        
        if MFMailComposeViewController.canSendMail() == false {
            Auxiliary.showMessage(title: "Error", body: "Your current device is not configured for sending email.")
            print("MFMailComposeViewController.canSendMail() will always return false if performed on a simulator")
            return ("", nil)
        }
        
        let mailViewController: MFMailComposeViewController = MFMailComposeViewController()
        
        let toRecipients: [String] = [DefaultMailAddressValue().value]
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            let dateFormatter:DateFormatter = DateFormatter()
            dateFormatter.dateStyle = .medium
            let date = dateFormatter.string(from: info.screening_date)
            mailViewController.mailComposeDelegate = self
            mailViewController.setSubject("Screening result of \(info.student_name) on \(date)")
            mailViewController.setToRecipients(toRecipients)
            
            let review = generateReview()
            var html = HTMLGenerator.HTML(html_name: html_name)
            html = html.replacingOccurrences(of: "***ANALYSIS1***", with: review, options: [], range: nil)
        }
        
    }
    
}
