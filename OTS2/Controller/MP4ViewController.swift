//
//  MP4ViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/10/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import AVFoundation
import AVKit
import UIKit

class MP4ViewController: UIViewController {

    // MARK: - LifeCycle
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        initiateSplashVideo()
    }
    
    // MARK: - Video Actions
    func initiateSplashVideo() {
        if let videoPath = Bundle.main.path(forResource: "splash", ofType: "mp4") {
            let videoURL = NSURL.fileURL(withPath: videoPath)
            let videoPlayer = AVPlayer(url: videoURL)
            let videoPlayerLayer = AVPlayerLayer(player: videoPlayer)
            videoPlayerLayer.frame = view.bounds
            videoPlayerLayer.videoGravity = AVLayerVideoGravity.resizeAspectFill
            view.layer.addSublayer(videoPlayerLayer)
            videoPlayer.isMuted = true
            videoPlayer.play()
            NotificationCenter.default.addObserver(self, selector: #selector(playerDidFinish(notification:)), name: NSNotification.Name.AVPlayerItemDidPlayToEndTime, object: nil)
        } else {
            performSegue(withIdentifier: "splash_finished", sender: nil)
        }
    }
    

    @objc func playerDidFinish(notification: NSNotification) {
        performSegue(withIdentifier: "splash_finished", sender: nil)
    }
    
    // MARK: - Status BarStyle
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        .lightContent
    }
}
