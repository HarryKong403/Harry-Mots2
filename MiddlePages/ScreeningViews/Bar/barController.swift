//
//  barController.swift
//  configureReportWithTests
//
//  Created by Ben Fute on 1/12/24.
//

import Foundation
import UIKit
import SwiftUI

class metalViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        self.view.frame = CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160 , UIScreen.main.bounds.width - 50 - 160)
        var renderer = render(withView: self.view)
        //renderer.render()
        renderer.renderCompare()
    }


}


struct barController: UIViewControllerRepresentable {
    class Coordinator: NSObject {
        // Implement any coordinator logic if needed
    }
    
    func makeCoordinator() -> Coordinator {
        return Coordinator()
    }
    
    func makeUIViewController(context: Context) -> UIViewController {
        let metalViewController = metalViewController()
        return metalViewController
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        // Impelment any logic if needed
    }
}
