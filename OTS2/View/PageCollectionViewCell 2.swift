//
//  PageCollectionViewCell.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/30/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class PageComprehensionCollectionViewCell: UICollectionViewCell {
    
    fileprivate let repeate_Button: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(#imageLiteral(resourceName: "repeatNotPressed").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    fileprivate let zero_pushedButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(#imageLiteral(resourceName: "0_pushed").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    fileprivate let voice_recoderButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(#imageLiteral(resourceName: "SLPS_StartRecord").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    fileprivate let note_listButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(#imageLiteral(resourceName: "noteicon").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    fileprivate let plus_addButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(#imageLiteral(resourceName: "+1").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    fileprivate let horizentalStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = 15
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    fileprivate let question_typeLabel: UILabel = {
        let label = UILabel()
        label.text = "Function & Question comprehension"
        label.font = UIFont.systemFont(ofSize: 17, weight: .regular)
        label.font = UIFont(name: "PingFang HK", size: 17)
        return label
    }()
    
    fileprivate let guide_typeLabel: UILabel = {
        let label = UILabel()
        label.text = "Clinician does not show child picture and says:"
        label.font = UIFont.systemFont(ofSize: 17, weight: .regular)
        label.font = UIFont(name: "PingFang HK", size: 17)
        return label
    }()
    
    fileprivate let questionLabel: UILabel = {
        let label = UILabel()
        label.text = "A man bought a shirt, a towel and a hat. Which one did he buy to dry his hands?"
        label.font = UIFont.systemFont(ofSize: 24, weight: .regular)
        label.numberOfLines = 0
        label.textAlignment = .center
        label.font = UIFont(name: "PingFang HK", size: 24)
        return label
    }()
    
    fileprivate let verticalSatckView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 15
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    
    fileprivate let screen_ImageView: UIImageView = {
       let imageView = UIImageView()
        imageView.image = #imageLiteral(resourceName: "1- Man with faucet").withRenderingMode(.alwaysOriginal)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    fileprivate let t_shirtButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.imageView?.contentMode = .scaleAspectFit
        button.setImage(#imageLiteral(resourceName: "301_shirt").withRenderingMode(.alwaysOriginal), for: .normal)
        button.layer.borderWidth = 0.5
        button.layer.borderColor = UIColor.lightGray.cgColor
        button.layer.cornerRadius = 15
        button.layer.masksToBounds = true
        button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        return button
    }()
    
    fileprivate let hatButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.imageView?.contentMode = .scaleAspectFit
        button.layer.borderWidth = 0.5
        button.layer.borderColor = UIColor.lightGray.cgColor
        button.layer.cornerRadius = 15
        button.layer.masksToBounds = true
        button.setImage(#imageLiteral(resourceName: "301_hat").withRenderingMode(.alwaysOriginal), for: .normal)
        button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        return button
    }()
    
    fileprivate let yellow_towelButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.imageView?.contentMode = .scaleAspectFit
        button.layer.borderWidth = 0.5
        button.layer.borderColor = UIColor.lightGray.cgColor
        button.layer.masksToBounds = true
        button.layer.cornerRadius = 15
        button.setImage(#imageLiteral(resourceName: "301_yellow towel").withRenderingMode(.alwaysOriginal), for: .normal)
        button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        return button
    }()
    
    fileprivate let tissue_Button: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.imageView?.contentMode = .scaleAspectFit
        button.layer.borderWidth = 0.5
        button.layer.borderColor = UIColor.lightGray.cgColor
        button.layer.cornerRadius = 15
        button.layer.masksToBounds = true
        button.setImage(#imageLiteral(resourceName: "301_tissuebox").withRenderingMode(.alwaysOriginal), for: .normal)
        button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        return button
    }()
    
    fileprivate let hair_dryerButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.imageView?.contentMode = .scaleAspectFit
        button.layer.borderWidth = 0.5
        button.layer.borderColor = UIColor.lightGray.cgColor
        button.layer.cornerRadius = 15
        button.layer.masksToBounds = true
        button.setImage(#imageLiteral(resourceName: "301_hairdryer").withRenderingMode(.alwaysOriginal), for: .normal)
        button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        return button
    }()
    
    fileprivate let horizontalAnswerStackView: UIStackView = {
       let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = 15
        stackView.distribution = .fillEqually
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        self.backgroundColor = .white
        setupVerticalStackView()
        setupRepeate_Button()
        setupStackView()
        setupScreenImageView()
        setupHorizentalStackViewAnswers()
    }
    
    fileprivate func setupHorizentalStackViewAnswers() {
        
        self.addSubview(horizontalAnswerStackView)
        horizontalAnswerStackView.addArrangedSubviews([
            t_shirtButton,
            hatButton,
            yellow_towelButton,
            tissue_Button,
            hair_dryerButton
        ])
        
        horizontalAnswerStackView.topAnchor.constraint(equalTo: screen_ImageView.bottomAnchor, constant: 50).isActive = true
        horizontalAnswerStackView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20).isActive = true
        horizontalAnswerStackView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20).isActive = true
        horizontalAnswerStackView.heightAnchor.constraint(equalToConstant: 120).isActive = true
    }
    
    fileprivate func setupScreenImageView() {
        self.addSubview(screen_ImageView)
        screen_ImageView.topAnchor.constraint(equalTo: verticalSatckView.bottomAnchor, constant: 15).isActive = true
        screen_ImageView.centerXAnchor.constraint(equalTo: verticalSatckView.centerXAnchor).isActive = true
        screen_ImageView.widthAnchor.constraint(equalToConstant: 400).isActive = true
        screen_ImageView.heightAnchor.constraint(equalToConstant: 400).isActive = true
    }
    
    fileprivate func setupVerticalStackView() {
        
        self.addSubview(verticalSatckView)
        verticalSatckView.addArrangedSubviews([
            question_typeLabel,
            guide_typeLabel,
            questionLabel
        ])
        verticalSatckView.topAnchor.constraint(equalTo: self.topAnchor, constant: 100).isActive = true
        verticalSatckView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20).isActive = true
        
        verticalSatckView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20).isActive = true
    }
    
    
    fileprivate func setupRepeate_Button() {
        self.addSubview(repeate_Button)
        repeate_Button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        repeate_Button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        repeate_Button.topAnchor.constraint(equalTo: self.topAnchor, constant: 80).isActive = true
        repeate_Button.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -40).isActive = true
    }
    
    fileprivate func setupStackView() {
        
        self.addSubview(horizentalStackView)
        
        zero_pushedButton.widthAnchor.constraint(equalToConstant: 100).isActive = true
        zero_pushedButton.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        voice_recoderButton.widthAnchor.constraint(equalToConstant: 100).isActive = true
        voice_recoderButton.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        note_listButton.widthAnchor.constraint(equalToConstant: 100).isActive = true
        note_listButton.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        plus_addButton.widthAnchor.constraint(equalToConstant: 100).isActive = true
        plus_addButton.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        horizentalStackView.addArrangedSubviews([
            zero_pushedButton,
            voice_recoderButton,
            UIView(),
            note_listButton,
            plus_addButton
        ])
        horizentalStackView.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -100).isActive = true
        horizentalStackView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20).isActive = true
        horizentalStackView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20).isActive = true
        horizentalStackView.heightAnchor.constraint(equalToConstant: 120).isActive = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
