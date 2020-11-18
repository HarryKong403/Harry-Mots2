//
//  DetailTableViewCell.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/19/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class DetailTableViewCell: UITableViewCell {

    // MARK: - Properties
    
     let firstLabel: UILabel = {
       let label = UILabel()
        label.text = "First Label"
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        label.numberOfLines = 0
        label.textColor = UIColor.darkGray
        label.textAlignment = .left
        return label
    }()
    
     let secondLabel: UILabel = {
       let label = UILabel()
        label.text = "Second Label"
        label.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        label.textColor = UIColor.darkGray
        label.textAlignment = .left
        return label
    }()
    
     let thirdLabel: UILabel = {
       let label = UILabel()
        label.text = "Third Label"
        label.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        label.textAlignment = .left
        label.textColor = UIColor.darkGray
        return label
    }()
    
    let divideOne: UIView = {
       let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.heightAnchor.constraint(equalToConstant: 0.5).isActive = true
        view.backgroundColor = .lightGray
        return view
    }()
    
    let divideTwo: UIView = {
       let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.widthAnchor.constraint(equalToConstant: 0.5).isActive = true
        view.backgroundColor = .lightGray
        return view
    }()
    
     let playButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(#imageLiteral(resourceName: "play").withRenderingMode(.alwaysOriginal), for: .normal)
        button.imageView?.contentMode = .scaleAspectFit
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 38).isActive = true
        button.heightAnchor.constraint(equalToConstant: 38).isActive = true
        return button
    }()
    
    fileprivate let divider: UIView = {
        let view = UIView()
        view.backgroundColor = .lightGray
        view.translatesAutoresizingMaskIntoConstraints = false
        view.widthAnchor.constraint(equalToConstant: 2).isActive = true
        return view
    }()
    
    fileprivate let divider2: UIView = {
        let view = UIView()
        view.backgroundColor = .lightGray
        view.translatesAutoresizingMaskIntoConstraints = false
        view.widthAnchor.constraint(equalToConstant: 2).isActive = true
        return view
    }()
    
    var question_id: Int?
    let player = VoiceRecorder()
    var nowPlaying = false
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
   
    fileprivate func setupViews() {
        
        let vStack1 = UIStackView(arrangedSubviews: [
            firstLabel,
            divider
        ])
        
        vStack1.axis = .horizontal
        vStack1.spacing = 8
        vStack1.alignment = .fill
        vStack1.distribution = .fill
        
        let vStack2 = UIStackView(arrangedSubviews: [
            secondLabel,
            divider2
        ])
        vStack2.axis = .horizontal
        vStack2.spacing = 8
        vStack2.alignment = .fill
        vStack2.distribution = .fill
        
        let horizontalStack = UIStackView(arrangedSubviews: [
            vStack1,
            vStack2,
            thirdLabel,
            playButton
        ])
        
        horizontalStack.axis = .horizontal
        horizontalStack.spacing = 0
        horizontalStack.alignment = .center
        horizontalStack.distribution = .fillEqually
        
        self.contentView.addSubview(horizontalStack)
        
        horizontalStack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            horizontalStack.topAnchor.constraint(equalTo: contentView.topAnchor),
            horizontalStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            horizontalStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            horizontalStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
        
        playButton.addTarget(self, action: #selector(handlePlayButton), for: .touchUpInside)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func showPlayButtonIfNeeded() {
        if let id = question_id {
            player.question_id = id
            if player.load() == true {
                playButton.isHidden = false
            }
        }
    }
    
    @objc func handlePlayButton() {
        
        if let id = question_id {
            if nowPlaying == false {
                nowPlaying = true
                player.question_id = id
                player.play {
                    self.playButton.setImage(UIImage(named: "SLPS_Play"), for: .normal)
                    self.nowPlaying = false
                }
                
                playButton.setImage(UIImage(named: "stop"), for: .normal)
            } else {
                player.stopPlaying()
            }
        }
    }
    
}
