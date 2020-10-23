//
//  SliderBar.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/23/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import TextAttributes

class SliderBar: CALayer {
    
    
    // MARK: - Properties
    
    weak var slider: RangeSlider?
    
    var centerLine: CGFloat = 16.804
    var data = [(label:String, color:CGColor)]()
    var delimiter_height = CGFloat(0)
    let font = UIFont(name: "Avenir Next", size: 12)!
    let greenColor = UIColor(red: 0, green: CGFloat(132)/255, blue: 0, alpha: 1.0).cgColor
    var margin: CGFloat = 0.0
    var textAttributes = [NSAttributedString.Key: AnyObject]()
    var textHeight = CGFloat(0)
    
    
    // MARK: - Lifecycle
    override func draw(in ctx: CGContext) {
        
        updateProperties()
        
        // Create noncolored horizontal line
        let cornerRadius = CGFloat(1.0)
        let theRect = CGRect(x: bounds.origin.x + margin, y: bounds.origin.y + 0.0, width: bounds.width - 2 * margin, height: 5.0)
        let path = UIBezierPath(roundedRect: theRect, cornerRadius: cornerRadius)
        ctx.addPath(path.cgPath)
        
        // Fill the highlighted range
        if data.count == 0 || data.count == 1 {
            return
        }
        
        let segment = (theRect.width) / CGFloat(data.count - 1)
        let centerHeightLine = CGFloat(2.0)
        
        // Color each segment
        for i in 0..<data.count - 1 {
            
            // Color new segments white
            ctx.setFillColor(UIColor.white.cgColor)
            var rect = CGRect(x: CGFloat(i) * segment + margin, y: centerLine - centerHeightLine / 2, width: segment, height: centerHeightLine + 1)
            ctx.fill(rect)
            
            // Color new segments with specified color
            ctx.setFillColor(data[i].color)
            rect = CGRect(x: CGFloat(i) * segment + margin, y: centerLine - centerHeightLine / 2, width: segment, height: centerHeightLine)
            ctx.fill(rect)

        }
        
        // Draw vertical lines
        for i in 0..<data.count {
            
            let delimiter_width: CGFloat = 1.0
            
            ctx.setFillColor(greenColor)
            let x = CGFloat(i) * segment + margin - delimiter_width / 2
            
            let rect2 = CGRect(x: x, y: 0, width: delimiter_width, height: delimiter_height)
            ctx.fill(rect2)
        }
        
        ctx.translateBy(x: 0, y: self.bounds.size.height)
        ctx.scaleBy(x: 1.0, y: -1.0)
        ctx.textMatrix = CGAffineTransform.identity
        
        // Draw numbers underneath track
        for i in 0..<data.count {
            
            let text = data[i].label
            let textSize = text.size(withAttributes: [NSAttributedString.Key.font: textAttributes])
            let y = bounds.height - textSize.height - delimiter_height
            
            if text == "N/A" {
                _ = SliderUtilities.drawText(context: ctx, text: text as NSString, attributes: textAttributes, x: CGFloat(i) * segment + 10, y: y)
            }
            else if text == "10" {
                _ = SliderUtilities.drawText(context: ctx, text: text as NSString, attributes: textAttributes, x: CGFloat(i) * segment - 6, y: y)
                
            } else {
                _ = SliderUtilities.drawText(context: ctx, text: text as NSString, attributes: textAttributes, x: CGFloat(i) * segment + margin, y: y)
            }
           
        }
    }
    
    // MARK: - Actions
    func updateProperties() {
        
        // Add custom color and font to 'textAttributes'
        textAttributes[NSAttributedString.Key(rawValue: NSAttributedString.Key.foregroundColor.rawValue)] = greenColor
        textAttributes[NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue)] = font
        
        textHeight = "0".size(withAttributes: (textAttributes)).height
        delimiter_height = bounds.height - textHeight
        
        centerLine = delimiter_height / 2
        
    }
}


class SliderUtilities {
    
    static func drawText(context: CGContext, text: NSString, attributes: [NSAttributedString.Key: AnyObject], x: CGFloat, y: CGFloat) -> CGSize {
        
        let font = attributes[NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue)] as! UIFont
        let attributedString = NSAttributedString(string: text as String, attributes: attributes)
        let textSize = text.size(withAttributes: attributes)
        
        let textPath = CGPath(rect: CGRect(x: x - textSize.width / 2, y: y + font.descender, width: ceil(textSize.width), height: ceil(textSize.height)), transform: nil)
        let frameSetter = CTFramesetterCreateWithAttributedString(attributedString)
        let frame = CTFramesetterCreateFrame(frameSetter, CFRange(location: 0, length: attributedString.length), textPath, nil)
        
        
        CTFrameDraw(frame, context)
        
        return textSize
        
    }
}
