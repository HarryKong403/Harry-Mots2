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
        var html = HTMLGenerator.HTML(html_name: html_name)
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            let dateFormatter:DateFormatter = DateFormatter()
            dateFormatter.dateStyle = .medium
            let date = dateFormatter.string(from: info.screening_date)
            mailViewController.mailComposeDelegate = self
            mailViewController.setSubject("Screening result of \(info.student_name) on \(date)")
            mailViewController.setToRecipients(toRecipients)
            
            let review = generateReview()
            html = html.replacingOccurrences(of: "***ANALYSIS1***", with: review, options: [], range: nil)
            
            for audio in AudioRecorder2.instance.list() {
                
                if let info = ScreeningDataManager.instance.currentInfo() {
                    let path = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] + "/\(info.id)/" + audio
                    
                    if let data = FileManager.default.contents(atPath: path) {
                        mailViewController.addAttachmentData(data, mimeType: "audio/aac", fileName: audio)
                    }
                }
            }
            
        }
        
        return (html, mailViewController)
        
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
    
 /*   @objc func html_Mail(_ sender: AnyObject) {
        
        let x = html_prepare(html_name: "result")
        if let mailViewController = x.mailController {
            var html = x.html
            
            let radarChart_png = convertToPNG(scrollView.radarChartView)
            let radarChart_base64 = radarChart_png.base64EncodedString(options: NSData.Base64EncodingOptions.lineLength64Characters)
            
            let radar_source = "data:image/png;base64,\(radarChart_base64)"
            html = html.replacingOccurrences(of: "radar.png", with: radar_source, options: [], range: nil)
            
            let barChart_png = convertToPNG(scrollView.barChartView)
            
            let barChart_base64 = barChart_png.base64EncodedString(options: NSData.Base64EncodingOptions.lineLength64Characters)
            let barChart_source = "data:image/png;base64,\(barChart_base64)"
            html = html.replacingOccurrences(of: "bar.png", with: barChart_source, options: [], range: nil)
            
            mailViewController.setMessageBody(html, isHTML: true)
            self.present(mailViewController, animated: true, completion: nil)
        }
    }
    
    // attach graph data in order to show graph in gmail@objc .
    @objc func html_Gmail(_ sender: AnyObject) {
        
        let x = html_prepare(html_name: "result_gmail")
        
        if let mailViewController = x.mailController {
            let html = x.html
            
            let radarChartPNG = convertToPNG(scrollView.radarChartView)
            let barChartPNG = convertToPNG(scrollView.barChartView)
            
            mailViewController.addAttachmentData(radarChartPNG as Data, mimeType: "image/png", fileName: "radar.png")
            mailViewController.addAttachmentData(barChartPNG as Data, mimeType: "image/png", fileName: "bar.png")
            
            mailViewController.setMessageBody(html, isHTML: true)
            self.present(mailViewController, animated: true, completion: nil)
        }
    } */
    
}
