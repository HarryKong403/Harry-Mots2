//
//  Auxiliary.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/17/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation
import SwiftMessages


class Auxiliary {
    static func durationAsString(duration: Int) -> String {
        var result = ""

        switch(duration) {
        case 0...1:
            result = "\(duration) second"
            break

        case 2...59:
            result = "\(duration) seconds"
            break

        default:
            let min = duration / 60
            let sec = duration % 60

            if( min == 1 ) {
                result = "\(min) minute"
            } else {
                result = "\(min) minutes"
            }

            if( sec == 0 || sec == 1 ) {
                result += " \(sec) second"
            } else {
                result += " \(sec) seconds"
            }
        }

        return result

    }



    static func showMessage(title: String, body: String, theme: Theme = .info) {
        let view = MessageView.viewFromNib(layout: .messageView)
        var config = SwiftMessages.Config()

        view.configureTheme(.info)
        view.configureDropShadow()
        view.button?.isHidden = true

        config.duration = .seconds(seconds: 5)

        let iconText = ["🐸", "🐷", "🐬", "🐠", "🐍", "🐹", "🐼", "😶","🍎", "🍐", "🍋", "🍆", "🍇", "🍓"].randomElement()!

        
        view.configureContent(title: title, body: body, iconText: iconText)
        SwiftMessages.show(config: config, view: view)
    }

    static func showScrollableNotice(time: Double) {
        let view = MessageView.viewFromNib(layout: .messageView)
        var config = SwiftMessages.Config()

        view.configureTheme(.info)
        view.configureDropShadow()
        view.button?.isHidden = true

        config.duration = .seconds(seconds: time)
        config.presentationStyle = .bottom

        let iconText = "⬇️"
        view.configureContent(title: "Scrollable Contents", body: "Swipe down to see more contents.", iconText: iconText)
        SwiftMessages.show(config: config, view: view)
    }

    static func twoYearCheck(date: Date, screeningDate: Date, age: Int, result: String) -> String
    {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy/MM/dd"
        let dateString = formatter.string(from: date)
        
        let calendar = Calendar.current
        let year = calendar.dateComponents([.year], from: screeningDate, to: date).year!
        
        var resultText = ""
        if result == "Passed" {
            resultText = " (<font color=\"gray\">\(result)</font>)"
        } else {
            resultText = " (<font color=\"red\">\(result)</font>)"
        }
        
        // 5歳未満かつ2年以上前
        let htmlText:String
        
        if year <= -2 && age < 5{
            htmlText = "<font color=\"gray\">\(dateString)</font> <font color=\"red\">check?</font>" + resultText
        } else {
            htmlText = "<font color=\"gray\">\(dateString)</font>" + resultText
        }
        
        return htmlText
    }
    
    static func handleHtml(string: String) -> NSAttributedString {
        var returnStr = NSMutableAttributedString()
        do {
            returnStr = try NSMutableAttributedString(data: string.data(using: String.Encoding.unicode, allowLossyConversion: true)!, options: convertToNSAttributedStringDocumentReadingOptionKeyDictionary([ convertFromNSAttributedStringDocumentAttributeKey(NSAttributedString.DocumentAttributeKey.documentType): convertFromNSAttributedStringDocumentType(NSAttributedString.DocumentType.html)]), documentAttributes: nil)
            
            let fullRange: NSRange = NSMakeRange(0, returnStr.length)
            if let font = UIFont(name: "AvenirNext-Regular", size: 17) {
                returnStr.addAttributes(convertToNSAttributedStringKeyDictionary([convertFromNSAttributedStringKey(NSAttributedString.Key.font) : font]), range: fullRange)
            } else {
                returnStr.addAttributes(convertToNSAttributedStringKeyDictionary([convertFromNSAttributedStringKey(NSAttributedString.Key.font) : UIFont.systemFont(ofSize: 17.0)]), range: fullRange)
            }
            
        } catch {
            print(error)
        }
        return returnStr
    }

}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertToNSAttributedStringDocumentReadingOptionKeyDictionary(_ input: [String: Any]) -> [NSAttributedString.DocumentReadingOptionKey: Any] {
    return Dictionary(uniqueKeysWithValues: input.map { key, value in (NSAttributedString.DocumentReadingOptionKey(rawValue: key), value)})
}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertFromNSAttributedStringDocumentAttributeKey(_ input: NSAttributedString.DocumentAttributeKey) -> String {
    return input.rawValue
}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertFromNSAttributedStringDocumentType(_ input: NSAttributedString.DocumentType) -> String {
    return input.rawValue
}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertToNSAttributedStringKeyDictionary(_ input: [String: Any]) -> [NSAttributedString.Key: Any] {
    return Dictionary(uniqueKeysWithValues: input.map { key, value in (NSAttributedString.Key(rawValue: key), value)})
}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertFromNSAttributedStringKey(_ input: NSAttributedString.Key) -> String {
    return input.rawValue
}

