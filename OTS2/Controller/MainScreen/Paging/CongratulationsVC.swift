//
//  CongratulationsViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/1/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class CongratulationsVC: QuestionBaseVC, SwiftPopTipViewDelegate, CAAnimationDelegate {
    
    
    @IBOutlet weak var backgroundImageView: UIImageView!
    @IBOutlet weak var label: UILabel!

    @IBOutlet weak var Beppe: UIImageView!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        Beppe.isUserInteractionEnabled = true
        Beppe.tag = 1
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    override func viewWillAppear(_ animated: Bool) {
        if let info = ScreeningDataManager.instance.currentInfo() {

            let image = UIImage(named: "congratulations_page_bkg")
            backgroundImageView.image = image

            let strokeTextAttributes = [
                convertFromNSAttributedStringKey(NSAttributedString.Key.strokeColor) : UIColor.black,
                convertFromNSAttributedStringKey(NSAttributedString.Key.foregroundColor) : UIColor.white,
                convertFromNSAttributedStringKey(NSAttributedString.Key.strokeWidth) : -2.0,
                ] as [String : Any]

            guard let studentName = info.student_name else { return }
            guard let student_familyname = info.family_name else { return }
            
            let attributedText = NSAttributedString(string: "All Finished\n\(studentName) \(student_familyname)", attributes: convertToOptionalNSAttributedStringKeyDictionary(strokeTextAttributes))
           
            label.attributedText = attributedText
        }

    }


    override func viewDidAppear(_ animated: Bool) {
        setSwipeGesture(value: false)

        SoundManager.shared.add(filename: "all_finished.mp3")
        SoundManager.shared.play()

        showballoon()

        RunLoop.current.run(until: NSDate(timeIntervalSinceNow: 1.0) as Date)
        Beppe.image = UIImage(named: "animation11")
        RunLoop.current.run(until: NSDate(timeIntervalSinceNow: 1.0) as Date)
        animate(image: Beppe, completion: nil)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        setSwipeGesture(value: true)

        SoundManager.shared.stop()
    }


    func showballoon() {
        poptipview = SwiftPopTipView(message: "Press this button to go to the result screen.")
        poptipview!.delegate = self

        if let tabbar = self.tabBarController {
            if tabbar is MainScreenTabBarController {
                let tabbarVC = tabbar as! MainScreenTabBarController
                guard let item = tabbarVC.viewControllers?[4] else { return }
                poptipview!.presentPointingAtView(item.view, containerView: self.view, animated: true)
            }
        }
    }

    func popTipViewWasDismissedByUser(_ popTipView: SwiftPopTipView) {

    }

    var animationCount = 0
    var initialPosition: CGPoint = CGPoint(x: 0, y: 0)

    var completion: (()->Void)?

    func animate(image: UIImageView, completion: (()->Void)?) {
        Beppe.isUserInteractionEnabled = false
        self.animateSub(image: image, speed: 1.0)
    }
    
    func animateSub(image: UIImageView, speed: Float) {

        let animation = CAKeyframeAnimation(keyPath: "position")
        animation.fillMode = CAMediaTimingFillMode.forwards
        animation.isRemovedOnCompletion = false
        animation.duration = 1.0

        // 放物線のパスを生成
        let path = CGMutablePath()
        initialPosition = image.center
        let jumpHeight = CGFloat(200)
        let endPos = CGPoint(x: initialPosition.x + 300, y: initialPosition.y)

        path.move(to: CGPoint(x: initialPosition.x, y: initialPosition.y))
        path.addCurve(to: CGPoint(x: endPos.x, y: endPos.y),
                            control1: CGPoint(x: initialPosition.x - jumpHeight/2, y: initialPosition.y - jumpHeight),
                            control2: CGPoint(x: endPos.x - jumpHeight/2, y: initialPosition.y - jumpHeight)
        )
        

        // パスをCAKeyframeAnimationオブジェクトにセット
        animation.path = path
        animation.duration = 1
        animation.speed = speed
        
        if speed > 0
        {
            animation.isRemovedOnCompletion = false
            animation.fillMode = CAMediaTimingFillMode.forwards
            animation.delegate = self // <- STEP 2 - SET THE DELEGATE
        }

        // コンテンツアニメーション
        let contentAnimation = CAKeyframeAnimation(keyPath: "contents")
        var frames = Array<CGImage>()
        frames.append(UIImage(named: "animation11")!.cgImage!)
        frames.append(UIImage(named: "animation10")!.cgImage!)
        frames.append(UIImage(named: "animation2")!.cgImage!)
        frames.append(UIImage(named: "animation3")!.cgImage!)
        frames.append(UIImage(named: "animation4")!.cgImage!)
        frames.append(UIImage(named: "animation5")!.cgImage!)
        frames.append(UIImage(named: "animation6")!.cgImage!)
        frames.append(UIImage(named: "animation7")!.cgImage!)
        frames.append(UIImage(named: "animation8")!.cgImage!)
        frames.append(UIImage(named: "animation9")!.cgImage!)
        frames.append(UIImage(named: "animation10")!.cgImage!)
        frames.append(UIImage(named: "animation11")!.cgImage!)
        contentAnimation.values = frames
        contentAnimation.duration = 1
//        contentAnimation.calculationMode = kCAAnimationDiscrete

        // レイヤーにアニメーションを追加
        image.layer.add(animation, forKey: nil)
        image.layer.add(contentAnimation, forKey: "contents")
        
        image.layer.contents = UIImage(named: "animation11")!.cgImage!
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        touches.forEach{
            if $0.view!.tag == 1
            {
                animate(image: Beppe, completion: nil)
            }
        }
    }
    
    
    func startJump(view: UIView, startPos: CGPoint, targetPos: CGPoint, height: CGFloat, duration: TimeInterval ) {
        let pathAnimation = CAKeyframeAnimation(keyPath: "position")
        pathAnimation.calculationMode = CAAnimationCalculationMode.paced
        pathAnimation.fillMode = CAMediaTimingFillMode.forwards
        pathAnimation.isRemovedOnCompletion = false
        
        let curvedPath = CGMutablePath()
        curvedPath.move(to: CGPoint(x: startPos.x, y: startPos.y))
        curvedPath.addCurve(to: CGPoint(x: targetPos.x, y: targetPos.y),
                            control1: CGPoint(x: startPos.x, y: startPos.y - height),
                            control2: CGPoint(x: targetPos.x, y: startPos.y - height)
        )
        
        
        pathAnimation.path = curvedPath
        
        pathAnimation.duration = duration
        pathAnimation.delegate = self
        
        view.layer.add(pathAnimation, forKey: "curveAnimation")
    }
    
    
    
    
    func animationDidStop(_ anim: CAAnimation, finished flag: Bool) {
        
        let targetPosition = CGPoint(x: initialPosition.x + 300, y: initialPosition.y)
        let targetPosition2 = CGPoint(x: initialPosition.x + 200, y: initialPosition.y)
        let targetPosition3 = CGPoint(x: initialPosition.x + 100, y: initialPosition.y)
        
        switch( animationCount ) {
        case 0:
            Beppe.image = UIImage(named: "animation11")
            startJump(view: Beppe, startPos: targetPosition, targetPos: targetPosition2, height: 50, duration: 0.25)
        case 1:
            Beppe.image = UIImage(named: "animation11")
            startJump(view: Beppe, startPos: targetPosition2, targetPos: targetPosition3, height: 50, duration: 0.25)
        case 2:
            Beppe.image = UIImage(named: "animation11")
            startJump(view: Beppe, startPos: targetPosition3, targetPos: initialPosition, height: 50, duration: 0.25)
        case 3:
            SoundManager.shared.add(filename: "thank_you.mp3")
            SoundManager.shared.play()
            Beppe.isUserInteractionEnabled = true
        default:
            Beppe.isUserInteractionEnabled = true
            
        }
        
        animationCount = (animationCount + 1) % 4
    }
}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertFromNSAttributedStringKey(_ input: NSAttributedString.Key) -> String {
    return input.rawValue
}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertToOptionalNSAttributedStringKeyDictionary(_ input: [String: Any]?) -> [NSAttributedString.Key: Any]? {
    guard let input = input else { return nil }
    return Dictionary(uniqueKeysWithValues: input.map { key, value in (NSAttributedString.Key(rawValue: key), value)})
}

