//
//  Question11VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/4/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question11VC: QuestionBaseVC {
    
    @IBOutlet weak var imageView11: UIImageView!
    @IBOutlet weak var container1View: UIView!
    @IBOutlet weak var container2View: UIView!
    @IBOutlet weak var gobackButton: UIButton!
    @IBOutlet weak var tapHereButtonTopConstraint: NSLayoutConstraint!

    @IBOutlet var tapGesture: UITapGestureRecognizer!
    @IBOutlet weak var tapHereButton: UIButton!
    
    // Handles the orientation of the screen
    
    var correctAreas = [CGRect]()
    
    var isLandscape = false;
    
    @objc func deviceOrientationDidChange(){
        let screenSize = UIScreen.main.bounds.height
        if UIDevice.current.orientation.isLandscape
        {
            //the "show picture only" button
            tapHereButtonTopConstraint.constant = (screenSize * 0.55)
            isLandscape = true;
        }
        else//portrait
        {
            tapHereButtonTopConstraint.constant = (screenSize * 0.65)
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        tapHereButton.titleLabel?.textAlignment = NSTextAlignment.center
        
        
        tapHereButton.backgroundColor = UIColor.green
        tapHereButton.shadowColor = UIColor.yellow
        tapHereButton.cornerRadius = 6.0
        tapHereButton.titleLabel!.font = UIFont.boldSystemFont(ofSize: 25)
        tapHereButton.setTitleColor(UIColor.systemBlue, for: .normal)
        tapHereButton.setTitleColor(UIColor.systemPink, for: .highlighted)
        
        if UIDevice.current.orientation.isPortrait
        {
            let screenSize = UIScreen.main.bounds.height
            //the "show picture only" button
            tapHereButtonTopConstraint?.constant = (screenSize * 0.55)
        }
        
        if UIDevice.current.orientation.isLandscape
        {
            let screenSize = UIScreen.main.bounds.height
            //the "show picture only" button
            tapHereButtonTopConstraint.constant = (screenSize * 0.45)
        }
        
        
        NotificationCenter.default.addObserver(self, selector: #selector(deviceOrientationDidChange), name: UIDevice.orientationDidChangeNotification, object: nil) //links orientation changes to deviceOrientationDidChange function
        
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        textview?.speak_automatically = false
        setImage_(imageView: imageView11)
        gobackButton.isHidden = true
        
    }
    
   
    
    @IBAction func tapHereToShowPictureOnly(_ sender: Any) {
        if let hilight = highlightView {
            hilight.removeFromSuperview()
        }
        loadCorrectArea()
        
        self.navigationController?.isNavigationBarHidden = true
        self.tabBarController?.tabBar.isHidden = true
        container1View.isHidden = true
        container2View.isHidden = true
        setSwipeGesture(value: false)
        
        gobackButton.isHidden = false
        tapHereButton.isHidden = true
        imageView11.isUserInteractionEnabled = true
        
        textview?.speakWithTSId()
        
    }
  
    
    @IBAction func show(_ sender: UIButton) {
        self.navigationController?.isNavigationBarHidden = false
        self.tabBarController?.tabBar.isHidden = false
        container1View.isHidden = false
        container2View.isHidden = false
   
        imageView11.isUserInteractionEnabled = false
        
        setSwipeGesture(value: true)
        
        gobackButton.isHidden = true
        tapHereButton.isHidden = false
    }
    
    
    
    func incorrect() {
        TextToSpeech.sharedInstance.speak(string: "Incorrect", delay: 0.0, completion: nil)
        ScreeningDataManager.instance.currentInfo()?.setAnswered(id: question.id, judge: "Failed")
        ScreeningDataManager.instance.save()
        buttonview?.set0Pushed()
        
        let button = UIButton()
        show(button)
    }
    
    func correct() {
        TextToSpeech.sharedInstance.speak(string: "Correct", delay: 0.0, completion: nil)
        ScreeningDataManager.instance.currentInfo()?.setAnswered(id: question.id, judge: "Passed")
        ScreeningDataManager.instance.save()
        buttonview?.setPlus1Pushed()
        
        let button = UIButton()
        show(button)
    }
    
    
    
    func loadCorrectArea() {
        correctAreas = [CGRect]()
        
        // print("image width = \(image.frame.width)")
        // print("image height = \(image.frame.height)")
        
        for i in (0 ..< question.buttons.count) {
            
            let buttonDescription = question.buttons[i].description
            let buttonDescriptionIntoArray = buttonDescription.components(separatedBy: ",")
            
            // (x1, y1, x2, y2)
            if buttonDescriptionIntoArray.count == 4 {
                
                let x1 = atof(buttonDescriptionIntoArray[0])
                let y1 = atof(buttonDescriptionIntoArray[1])
                let x2 = atof(buttonDescriptionIntoArray[2])
                let y2 = atof(buttonDescriptionIntoArray[3])
                
                if x1 != 0 && x2 != 0 && y1 != 0 && y2 != 0 {
                    let width = abs(x2 - x1)
                    let height = abs(y2 - y1)
                    print ("width = ", width)
                    print ("height = ", height)
                    
                    let rect = CGRect(x: x1, y: y1, width: width + 0.1 , height: height + 0.1)
                    print ("x = ", x1)
                    print ("y = ", y1)
                    
                    correctAreas.append(rect)
                } else {
                    
                }
            }
        }
    }
    
    // Deals with the pointer on the "Touch the child's body part" questions
    
    var highlightView: UIView? = nil
    
    @IBAction func handleTap(_ sender: UITapGestureRecognizer) {
        let location = sender.location(ofTouch: 0, in: self.imageView11)
        
        let x = location.x / imageView11.frame.width
        let y = location.y / imageView11.frame.height
        let point = CGPoint(x: x, y: y)
        
        
        if let highlight = highlightView {
            highlight.removeFromSuperview()
        }
        
        for i in (0 ..< question.buttons.count) {
            
            let aaa = question.buttons[i].description
            let bbb = aaa.components(separatedBy: ",")
            
            let x1 = atof(bbb[0])
            if (!isLandscape) { // PORTRAIT TOUCHSCREEN
                if ((x1 == 0.486702127659574) || (x1 == 0.466312056737589)) { // baby first two
                    highlightView = HilightCircle(frame: CGRect(x: location.x - 85, y: location.y - 75, width: 50, height: 50))
                } else if (x1 == 0.282801418439716) { // baby feet
                    highlightView = HilightCircle(frame: CGRect(x: location.x - 85, y: location.y - 150, width: 50, height: 50))
                } else if (x1 == 0.671985815602837) { // little boy ears
                    highlightView = HilightCircle(frame: CGRect(x: location.x - 95, y: location.y - 60, width: 50, height: 50))
                } else if ((x1 == 0.49113475177305) || (x1 == 0.421985815602837)) { // little boy
                    highlightView = HilightCircle(frame: CGRect(x: location.x - 85, y: location.y - 75, width: 50, height: 50))
                } else if (x1 == 0.418439716312057) { // little boy hair
                    highlightView = HilightCircle(frame: CGRect(x: location.x - 85, y: location.y - 50, width: 50, height: 50))
                } else if ((x1 == 0.187943262411348) || (x1 == 0.189716312056738)) { // little girl
                    highlightView = HilightCircle(frame: CGRect(x: location.x - 120, y: location.y - 95, width: 50, height: 50))
                }
            } else { // LANDSCAPE TOUCHSCREEN
                if ((x1 == 0.486702127659574) || (x1 == 0.466312056737589)) { // baby first two
                    highlightView = HilightCircle(frame: CGRect(x: location.x - 85, y: location.y - 75, width: 50, height: 50))
                } else if (x1 == 0.282801418439716) { // baby feet
                    highlightView = HilightCircle(frame: CGRect(x: location.x - 85, y: location.y - 100, width: 50, height: 50))
                } else if ((x1 == 0.671985815602837) || (x1 == 0.49113475177305) || (x1 == 0.421985815602837)) { // little boy
                    highlightView = HilightCircle(frame: CGRect(x: location.x - 80, y: location.y - 75, width: 50, height: 50))
                } else if (x1 == 0.418439716312057) { // little boy hair
                    highlightView = HilightCircle(frame: CGRect(x: location.x - 85, y: location.y - 50, width: 50, height: 50))
                } else if ((x1 ==  0.187943262411348) || (x1 == 0.189716312056738)) { // little girl
                    highlightView = HilightCircle(frame: CGRect(x: location.x - 120, y: location.y - 95, width: 50, height: 50))
                }
            }
        }
        
        
        if let hilight = highlightView {
            imageView11.addSubview(hilight)
        }
        
        
        self.navigationController?.isNavigationBarHidden = false
        self.tabBarController?.tabBar.isHidden = false
        setSwipeGesture(value: true)
        
        var correctFlag = false
        for each in correctAreas {
            if each.contains(point) {
                correctFlag = true
            }
        }
        
        if correctFlag == true {
            correct()
        } else {
            incorrect()
        }
    }
}






class HilightCircle: UIView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = UIColor.clear
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    override func draw(_ rect: CGRect) {
        let circle = UIBezierPath(ovalIn: CGRect(x: 0, y: 0, width: 50, height: 50))
        let color = UIColor(red: 1.0, green: 0, blue: 0, alpha: 0.5)
        color.setFill()
        circle.fill()
    }
}
