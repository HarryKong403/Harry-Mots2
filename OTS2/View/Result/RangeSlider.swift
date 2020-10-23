//
//  RangeSlider.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/23/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class RangeSlider: UIControl {
    
    override var frame: CGRect {
        didSet {
            
        }
    }
    
    var minimumValue: CGFloat = 0 {
        didSet {
            
        }
    }
    
    var maximumValue: CGFloat = 10.0 {
        didSet {
            
        }
    }
    
    var lowerValue: CGFloat = 0.0 {
        didSet {
            
        }
    }
    
    var upperValue: CGFloat = 5.0 {
        didSet {
            
        }
    }
    
    var data = [(label: String, color: CGColor)]() {
        didSet {
            
        }
    }
    
    var sliderControlLenght: CGFloat {
        return 20.0
    }
    
    private let trackLayer = SliderBar()
    private let sliderControl = SliderControl()
    private var previousLocation = CGPoint()

    override init(frame: CGRect) {
        super.init(frame: frame)
        
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
