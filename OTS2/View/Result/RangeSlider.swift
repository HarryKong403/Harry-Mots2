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
            updateLayerFrames()
        }
    }
    
    var minimumValue: CGFloat = 0 {
        didSet {
            updateLayerFrames()
        }
    }
    
    var maximumValue: CGFloat = 10.0 {
        didSet {
            updateLayerFrames()
        }
    }
    
    var lowerValue: CGFloat = 0.0 {
        didSet {
            updateLayerFrames()
        }
    }
    
    var upperValue: CGFloat = 5.0 {
        didSet {
            updateLayerFrames()
        }
    }
    
    var data = [(label: String, color: CGColor)]() {
        didSet {
            trackLayer.data = data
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
        
        trackLayer.slider = self
        trackLayer.contentsScale = UIScreen.main.scale
        layer.addSublayer(trackLayer)
        
//        sliderControl.slider = self
        sliderControl.contentsScale = UIScreen.main.scale
        layer.addSublayer(sliderControl)
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func updateViews() {
        updateLayerFrames()
    }
    
    private func updateLayerFrames() {
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        
        trackLayer.frame = bounds
        trackLayer.setNeedsDisplay()
        
        sliderControl.frame = CGRect(origin: thumbOriginForValue(upperValue), size: CGSize(width: sliderControlLenght, height: sliderControlLenght))
        sliderControl.setNeedsDisplay()

        CATransaction.commit()
    }
    func positionForValue(_ value: CGFloat) -> CGFloat {
        // returns location of image on track layer using "upperValue"
        return (bounds.width * value) / 10
    }
    private func thumbOriginForValue(_ value: CGFloat) -> CGPoint {
        // sliderControl x midpoint will line up with track layer x midpoint
        let x = positionForValue(value) - sliderControlLenght / 2.0
        // sliderControl y midpoint will line up with vertical line y midpoint
        return CGPoint(x: x, y: trackLayer.centerLine - (sliderControlLenght / 2))
    }
}

// Touch events
extension RangeSlider {
    
    override func beginTracking(_ touch: UITouch, with event: UIEvent?) -> Bool {
    
        previousLocation = touch.location(in: self)
        return true
    }
    
    override func continueTracking(_ touch: UITouch, with event: UIEvent?) -> Bool {
        let location = touch.location(in: self)

        // Determine how much the user has dragged
        let deltaLocation = location.x - previousLocation.x
        let deltaValue = (maximumValue - minimumValue) * deltaLocation / bounds.width

        previousLocation = location

        // Update values
        upperValue += deltaValue
        upperValue = boundValue(upperValue, toLowerValue: minimumValue, upperValue: maximumValue)

        sendActions(for: .valueChanged)
        return true
    }
    
    override func endTracking(_ touch: UITouch?, with event: UIEvent?) {
        // Update after the tracking has ended
    }
    
    private func boundValue(_ value: CGFloat, toLowerValue lowerValue: CGFloat, upperValue: CGFloat) -> CGFloat {
        return min(max(value, lowerValue), upperValue)
    }
    
}


