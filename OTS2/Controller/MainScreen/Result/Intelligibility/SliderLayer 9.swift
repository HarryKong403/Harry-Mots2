//
//  SliderLayer.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/25/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import QuartzCore

class SliderLayer: CALayer {
    
    weak var slider: RangeSlider?
    
    override func draw(in ctx: CGContext) {
        let circle = UIBezierPath(ovalIn: bounds)
        let darkBlue = UIColor(red: CGFloat(70)/255, green: CGFloat(100)/255, blue: CGFloat(150)/255, alpha: 1.0).cgColor
        
        ctx.setFillColor(darkBlue)
        ctx.addPath(circle.cgPath)
        ctx.fillPath()
    }
    
}
