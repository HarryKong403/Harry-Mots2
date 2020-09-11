//
//  TitleViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/10/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import AVFoundation
import AVKit
import UIKit

class TitleViewController: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet var backgroundImageView: UIImageView!
    @IBOutlet var beppeImageView: UIImageView!
    @IBOutlet var beppePortraite: NSLayoutConstraint!
    @IBOutlet var jumpButton: UIButton!
    @IBOutlet var welcomeButton: UIButton!
    @IBOutlet var welcomeButtonLowerContraints: NSLayoutConstraint!
    
    // MARK: - Properties
    var animationCount = 0
    var completion: (() -> Void)?
    var firstTime = true
    var player: AVAudioPlayer?
    var toolbar = UIToolbar()

    // MARK: - LifeCycle
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.view.layoutMargins = UIEdgeInsets.zero
        setupToolbar()
        
        // Device Orientation
        if UIDevice.current.orientation.isLandscape {
            let screenSize = UIScreen.main.bounds.height
            beppeImageView.isHidden = true
            jumpButton.isEnabled = false
            welcomeButtonLowerContraints.constant = (screenSize * 0.25)
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        if UIDevice.current.orientation.isPortrait {
            jumpBeppe(sender: UIButton())
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        player?.stop()
        SoundManager.shared.stop()
    }
    
    // MARK: - ToolBar Setup
    
    func setupToolbar() {
      
        toolbar.barStyle = .default
        toolbar.barTintColor = #colorLiteral(red: 0.7254206538, green: 0.7955206037, blue: 0.3596384525, alpha: 1)
        toolbar.tintColor = #colorLiteral(red: 0.2277134359, green: 0.4795486927, blue: 0.1618243456, alpha: 1)

        
        let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        
        let settingsButton = createBarButtonItem(with: "wrench.fill", and: 0, selector: #selector(handleSettings))
        
        let screenButton = createBarButtonItem(with: "play.circle.fill", and: 1, selector: #selector(handleScreen))
        
        let infoButton = createBarButtonItem(with: "info.circle", and: 2, selector: #selector(handleGetInfo))
        
        toolbar.items = [settingsButton, flexibleSpace, screenButton, flexibleSpace, infoButton]
        
        self.view.addSubview(toolbar)
        toolbar.translatesAutoresizingMaskIntoConstraints = false
        toolbar.bottomAnchor.constraint(equalTo: view.bottomAnchor).isActive = true
        toolbar.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        toolbar.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
        toolbar.heightAnchor.constraint(equalToConstant: 120).isActive = true
    }
    
    // MARK: - Navigation
    
    @objc func handleSettings() {
        performSegue(withIdentifier: "SettingsViewController", sender: nil)
    }
    
    @objc func handleScreen() {
        performSegue(withIdentifier: "ScreenTableViewController", sender: nil)
    }
    
    @objc func handleGetInfo() {
        performSegue(withIdentifier: "InfoViewController", sender: nil)
    }
    
    

    // MARK: - Status Bar
    override var preferredStatusBarStyle: UIStatusBarStyle {
        .lightContent
    }
    
    // MARK: - Custom BarButtom
    func createBarButtonItem(with imageName: String, and tagNumber: Int, selector: Selector?) -> UIBarButtonItem {
        
        var image = UIImage(named: imageName)
        UIGraphicsBeginImageContext(.init(width: 100.0, height: 100.0))
        image?.draw(in: .init(x: 0, y: 0, width: 100, height: 100))
        image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        image?.withTintColor(.white, renderingMode: .alwaysTemplate)
        let barButton = UIBarButtonItem(image: image, style: .plain, target: self, action: selector)
        barButton.tag = tagNumber
        return barButton
    }

    // MARK: - Actions
    
    func animate(image: UIImageView, completion: (() -> Void)?) {
        
        self.completion = completion
        var images = [CGImage]()
        images.append(UIImage(named: "Beppe1")!.cgImage!)
        
        let animation = CAKeyframeAnimation()
        animation.keyPath = "contents"
        animation.duration = 0.3
        animation.values = images
        animation.calculationMode = CAAnimationCalculationMode.discrete
        animation.repeatCount = 1
        animation.delegate = self
        image.layer.add(animation, forKey: "changePicture")
    }
    
    func animationDidStop(_ anim: CAAnimation, finished flag: Bool) {
        
        let initialPostion = beppeImageView.center
        
        let targetPosition = CGPoint(x: initialPostion.x + 200, y: initialPostion.y)
        let targetPosition2 = CGPoint(x: initialPostion.x + 133, y: initialPostion.y)
        let targetPosition3 = CGPoint(x: initialPostion.x + 66, y: initialPostion.y)
        
        switch animationCount {
        case 0:
            beppeImageView.image = UIImage(named: "BeppeJump")
            startJump(with: beppeImageView, from: initialPostion, to: targetPosition, height: 150, duration: 0.5)
        case 1:
            beppeImageView.image = UIImage(named: "Beppe1")
            startJump(with: beppeImageView, from: targetPosition, to: targetPosition2, height: 50, duration: 0.25)
        case 2:
            beppeImageView.image = UIImage(named: "Beppe2")
            startJump(with: beppeImageView, from: targetPosition2, to: targetPosition3, height: 50, duration: 0.25)
        case 3:
            beppeImageView.image = UIImage(named: "Beppe1")
            startJump(with: beppeImageView, from: targetPosition3, to: initialPostion, height: 50, duration: 0.25)
        default:
            beppeImageView.image = UIImage(named: "Beppe")
            completion?()
        }
        
        animationCount = (animationCount + 1) % 5
    }
    
    func startJump(with view: UIView, from startPosition: CGPoint, to targetPosition: CGPoint, height: CGFloat, duration: TimeInterval) {
        
        let pathAnimation = CAKeyframeAnimation(keyPath: "position")
        pathAnimation.calculationMode = CAAnimationCalculationMode.paced
        pathAnimation.fillMode = CAMediaTimingFillMode.forwards
        pathAnimation.isRemovedOnCompletion = false
        
        let curvedPath = CGMutablePath()
        curvedPath.move(to: CGPoint(x: startPosition.x, y: startPosition.y))
        curvedPath.addCurve(to: CGPoint(x: targetPosition.x, y: targetPosition.y), control1: CGPoint(x: startPosition.x, y: startPosition.y - height), control2: CGPoint(x: targetPosition.x, y: startPosition.y - height))
        
        pathAnimation.path = curvedPath
        pathAnimation.duration = duration
        pathAnimation.delegate = self
        
        view.layer.add(pathAnimation, forKey: "curveAnimation")
    }
    
    // Welcome Button
    @IBAction func welcomeSpeech(sender: AnyObject) {
        
        welcomeButton.isEnabled = false
        SoundManager.shared.add(filename: "screener_title.mp3")
        SoundManager.shared.play()
    }
    
    // Jump Button
    @IBAction func jumpBeppe(sender: AnyObject) {
        
        // Disable the button until animates end
        jumpButton.isEnabled = true
        
        guard let audioPath = Bundle.main.path(forResource: "I'm beppe", ofType: "m4a") else {
            print("Audio is not found.")
            return
        }
        
        do {
            player = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: audioPath))
        } catch {
            print("Could not load file.")
        }
        
        player?.delegate = self
        player?.play()
        animate(image: beppeImageView) {
            self.jumpButton.isEnabled = true
        }
    }
}

extension TitleViewController: AVAudioPlayerDelegate, CAAnimationDelegate {
    
}
