//
//  MyStepperCell.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/17/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import Eureka


public class MyStepperCell : Cell<Int>, CellType {
    
    public typealias Value = Int
    
    required public init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        height = { BaseRow.estimatedRowHeight }
    }
    
    required public init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public lazy var stepper: UIStepper = {
        let s = UIStepper()
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()
    
    public lazy var valueLabel: UILabel = {
        let l = UILabel()
        l.translatesAutoresizingMaskIntoConstraints = false
        l.numberOfLines = 1
        return l
    }()
    
    public override func setup() {
        super.setup()
        selectionStyle = .none
        
        addSubview(stepper)
        addSubview(valueLabel)
        
        addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "H:[v]-[s]-|", options: .alignAllCenterY, metrics: nil, views: ["s": stepper, "v": valueLabel]))
        addConstraint(NSLayoutConstraint(item: stepper, attribute: .centerY, relatedBy: .equal, toItem: contentView, attribute: .centerY, multiplier: 1.0, constant: 0))
        addConstraint(NSLayoutConstraint(item: valueLabel, attribute: .centerY, relatedBy: .equal, toItem: stepper, attribute: .centerY, multiplier: 1.0, constant: 0))
        
        stepper.addTarget(self, action: #selector(MyStepperCell.valueChanged), for: .valueChanged)
        stepper.value = Double(row.value ?? 0)
        
        valueLabel.textColor = stepper.tintColor
        valueLabel.text = "\(row.value ?? 0)%"
    }
    
    deinit {
        stepper.removeTarget(self, action: nil, for: .allEvents)
    }
    
    public override func update() {
        super.update()
        stepper.isEnabled = !row.isDisabled
        stepper.alpha = row.isDisabled ? 0.3 : 1.0
        valueLabel.alpha = row.isDisabled ? 0.3 : 1.0
    }
    
    @objc func valueChanged() {
        valueLabel.text = "\(Int(stepper.value))%"
        row.value = Int(stepper.value)
    }
}

// MARK: MyStepperCell

public class _MyStepperRow: Row<MyStepperCell> {
    required public init(tag: String?) {
        super.init(tag: tag)
        displayValueFor = nil
    }
}


/// Custom StepperCell for Eureka that has an integer value.
public final class MyStepperRow: _MyStepperRow, RowType {
    required public init(tag: String?) {
        super.init(tag: tag)
    }
}

