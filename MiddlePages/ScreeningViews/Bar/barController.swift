//
//  controller.swift
//  resizableMetalSwiftUI
//
//  Created by Ben Fute on 1/18/24.
//

import Foundation
import UIKit
import SwiftUI

class metalViewController: UIViewController {
    
    var metalView: MetalCAView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.metalView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
        self.view.addSubview(self.metalView!)
        self.metalView!.prepareForRender()
        
        let barData = [93, 98, 95, 98, 95, 100, 87]
        let barDataCompare = [85, 75, 92, 95, 84, 84, 81]

        self.metalView!.render(barData: barData, barDataCompare: nil)
    }
    
    func render(){
        let barData = [93, 98, 95, 98, 95, 100, 87]
        //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]

        self.metalView!.render(barData: barData, barDataCompare: nil)
    }

}

struct controller: UIViewControllerRepresentable {
    class Coordinator: NSObject {
        
    }
    
    func makeCoordinator() -> Coordinator {
        return Coordinator()
    }
    
    func makeUIViewController(context: Context) -> some UIViewController {
        let metalViewController = metalViewController()
        return metalViewController
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
        //
    }
}

//Quick implementation to show compare functionality
class metalViewControllerCompare: UIViewController {
    
    var metalView: MetalCAView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.metalView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
        self.view.addSubview(self.metalView!)
        self.metalView!.prepareForRender()
        
        let barData = [93, 98, 95, 98, 95, 100, 87]
        let barDataCompare = [85, 75, 92, 95, 84, 84, 81]

        self.metalView!.render(barData: barData, barDataCompare: barDataCompare)
    }
    
    func render(){
        let barData = [93, 98, 95, 98, 95, 100, 87]
        let barDataCompare = [85, 75, 92, 95, 84, 84, 81]

        self.metalView!.render(barData: barData, barDataCompare: barDataCompare)
    }
    func renderCompare(){
        let barData = [93, 98, 95, 98, 95, 100, 87]
        let barDataCompare = [85, 75, 92, 95, 84, 84, 81]

        self.metalView!.render(barData: barData, barDataCompare: barDataCompare)
    }
}


struct controllerCompare: UIViewControllerRepresentable {
    class Coordinator: NSObject {
        
    }
    
    func makeCoordinator() -> Coordinator {
        return Coordinator()
    }
    
    func makeUIViewController(context: Context) -> some UIViewController {
        let metalViewController = metalViewControllerCompare()
        return metalViewController
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
        //
    }
}
