//
//  PageCollectionViewCell.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/30/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class PageCollectionViewCell: UICollectionViewCell {
    
    fileprivate let repeate_Button: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(#imageLiteral(resourceName: "repeatNotPressed").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        self.backgroundColor = .white
        setupRepeate_Button()
    }
    
    fileprivate func setupRepeate_Button() {
        self.addSubview(repeate_Button)
        repeate_Button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        repeate_Button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        repeate_Button.topAnchor.constraint(equalTo: self.topAnchor, constant: 100).isActive = true
        repeate_Button.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -40).isActive = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
