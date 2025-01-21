//
//  controller.swift
//  resizableMetalSwiftUI
//
//  Created by Ben Fute on 1/18/24.
//

import Foundation
import UIKit
import SwiftUI
import simd
struct iconControllerRepresentable: UIViewControllerRepresentable {
    
    var mViewController = iconController()

    class Coordinator: NSObject {
        
    }
    
    func makeCoordinator() -> Coordinator {
        return Coordinator()
    }
    
    func makeUIViewController(context: Context) -> some UIViewController {
        return self.mViewController
    }
    

    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
        //
        typealias UIViewControllerType = iconController
        
    }
}

class iconCAView: UIView {
    var device: MTLDevice!
    var commandQueue: MTLCommandQueue!
    var renderPipelineState: MTLRenderPipelineState!
    var texture: MTLTexture!
    var depthTexture: MTLTexture!
    var pixelFormat: MTLPixelFormat = .bgra8Unorm
    var drawableRenderDescriptor: MTLRenderPassDescriptor!
    var viewportSize: vector_int2 = .init(0,0)
    var frameNumber: Int = 0
    var metalLayer: CAMetalLayer!
    //var displayLink: CAMetalDisplayLink!
    var displayLink: CADisplayLink!
    
    var depthState: MTLDepthStencilState!
    
    //Required for iOS Metal Layer Backing
    override class var layerClass: AnyClass {
        return CAMetalLayer.self
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initWithFrame(frame)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    convenience init() {
        self.init(frame: CGRect.zero)
    }
    
    func initWithFrame(_ frameRect: CGRect) {
        super.frame = frameRect
        pixelFormat = .bgra8Unorm
        metalLayer = layer as? CAMetalLayer //Make the layer's backing store a CAMetal Layer
        /*
         You can use a delegate object to provide the layer’s contents, handle the layout of any sublayers, and provide custom actions in response to layer-related changes.
         */
        metalLayer.delegate = self
        viewportSize.x = Int32(frameRect.size.width)
        viewportSize.y = Int32(frameRect.size.height)
        metalLayer.drawableSize = CGSize(width: CGFloat(viewportSize.x), height: CGFloat(viewportSize.y))
        metalLayer.pixelFormat = pixelFormat
        frameNumber = 0
        prepareForRender()
    }
    

    
    func drawableSizeWillChange(size: CGRect) {
        //print("Size change (\(size.size.width), \(size.size.height))")
        self.frame = size
        viewportSize.x = Int32(size.size.width)
        viewportSize.y = Int32(size.size.height)
    }
    
    func prepareForRender() {
        //Create Device, CommandQueue, Drawable RenderPassDescriptor, Vertex & Fragment functions, RenderPipelineDescriptor and RenderPipelineState.
        device = MTLCreateSystemDefaultDevice()
        metalLayer.device = device
        commandQueue = device.makeCommandQueue()
        
        drawableRenderDescriptor = MTLRenderPassDescriptor()
        //The action stored at the start of a rendering pass for this attatchment
        //The GPU writes a value to every pixel in the attachment at the start of the render pass
        drawableRenderDescriptor.colorAttachments[0].loadAction = MTLLoadAction.clear
        //The action performed at the end of a render pass - The GPU Stores the conteents of the render to the texture
        drawableRenderDescriptor.colorAttachments[0].storeAction = MTLStoreAction.store
        drawableRenderDescriptor.colorAttachments[0].clearColor = MTLClearColorMake(0.9, 0.9, 0.9, 1)
        //drawableRenderDescriptor.sampleCount = 1
        drawableRenderDescriptor.depthAttachment.clearDepth = 1.0
        
        let defaultLibrary = device.makeDefaultLibrary()
        let vertexFunction = defaultLibrary?.makeFunction(name: "vertexFunction")
        let fragmentFunction = defaultLibrary?.makeFunction(name: "fragmentFunction")
        

        
        let renderPipelineDescriptor = MTLRenderPipelineDescriptor()
        renderPipelineDescriptor.sampleCount = 1
        renderPipelineDescriptor.vertexFunction = vertexFunction
        renderPipelineDescriptor.fragmentFunction = fragmentFunction
        renderPipelineDescriptor.colorAttachments[0].pixelFormat = pixelFormat
        //An option that determines whether you can update a buffer's contents before related commands use the buffer (default is mutable)
        //Here, you can modify the buffer's contents
        renderPipelineDescriptor.vertexBuffers[0].mutability = .mutable
        //The pixel format of the attachment that stores depth data.
        renderPipelineDescriptor.depthAttachmentPixelFormat = .depth32Float
        
        //A MTLDepthStencilDescriptor object is used to define a configuration of the depth and stencil stages of a rendering pipeline.
        let depthDescriptor = MTLDepthStencilDescriptor()
        depthDescriptor.depthCompareFunction = MTLCompareFunction.less
        depthDescriptor.isDepthWriteEnabled = true
        depthState = device?.makeDepthStencilState(descriptor: depthDescriptor) //The depth state gets set in the renderencoder before drawing
        
        
        do {
            renderPipelineState = try device.makeRenderPipelineState(descriptor: renderPipelineDescriptor)
        } catch {
            print("Error creating pipeline state: \(error)")
        }
        
        //Set up the depth texture
        let depthTextureDescriptor = MTLTextureDescriptor()
        depthTextureDescriptor.width = Int(viewportSize.x)
        depthTextureDescriptor.height = Int(viewportSize.y)
        depthTextureDescriptor.pixelFormat = .depth32Float
        depthTextureDescriptor.storageMode = .private
        //Options that determine how you can use the texture (by default the property is shaderRead)
        depthTextureDescriptor.usage = .renderTarget
        
        depthTexture = device?.makeTexture(descriptor: depthTextureDescriptor)
        


    }
    
    func render() {
        
        //let barData = [93, 98, 95, 98, 95, 100, 87]
        var plot: [Shapes] = []
        
        
        

            // Create a unique color for each index of barData
        let color: vector_float4
        color = vector_float4(254 / 255,203 / 255,47 / 255,1.0)
        let colorCompare: vector_float4 = vector_float4(204 / 255,153 / 255,0 / 255,1.0)

        let blackColor: vector_float4 = vector_float4(0,0,0,1.0)
            
        let width:Float = 25
            //let colorCompare: vector_float4 = vector_float4(0,0,0,1)
            
        let y: Float = 50
            
            //The plot has a depth of 0.2, 0.1 will be drawn behind the plot, 0.3 in front of the plot.
        
        plot.append(Shapes(position: vector_float3(Float(-1 * width),-Float(viewportSize.y),0.2), color: blackColor))
        plot.append(Shapes(position: vector_float3(Float( width),-Float(viewportSize.y),0.2), color: blackColor))
        plot.append(Shapes(position: vector_float3(Float( width),-Float(viewportSize.y) + Float(y),0.2), color: color))
        
        plot.append(Shapes(position: vector_float3(Float( width),-Float(viewportSize.y) + Float(y),0.2), color: color))
        
        plot.append(Shapes(position: vector_float3(Float(-1 * width),-Float(viewportSize.y) + Float(y),0.2), color: colorCompare))
        plot.append(Shapes(position: vector_float3(Float(-1 * width),-Float(viewportSize.y),0.2), color: blackColor))
        
        
        
        
        
    

        frameNumber += 1
        metalLayer.drawableSize = CGSize(width: CGFloat(viewportSize.x), height: CGFloat(viewportSize.y))
        
        guard let currentDrawable = metalLayer.nextDrawable() else {
            print("currentDrawable error")
            return
        }
        
        let commandBuffer = commandQueue.makeCommandBuffer()
        
        drawableRenderDescriptor.colorAttachments[0].clearColor = MTLClearColorMake(0.9, 0.9, 0.9, 1)
        drawableRenderDescriptor.colorAttachments[0].texture = currentDrawable.texture //supply the metal shader with the texture in the render descriptor
        drawableRenderDescriptor.depthAttachment.texture = depthTexture!
        let renderEncoder = commandBuffer?.makeRenderCommandEncoder(descriptor: drawableRenderDescriptor)!
        
        //Set states
        renderEncoder?.setRenderPipelineState(renderPipelineState)
        renderEncoder?.setDepthStencilState(depthState)
        
        //ViewPort size must be set before the quad and triangle
        renderEncoder?.setVertexBytes(&viewportSize, length: MemoryLayout<vector_int2>.size, index: 1)
        
        renderEncoder?.setVertexBytes(plot, length: MemoryLayout<Shapes>.size * plot.count, index: 0)
        
        if(plot.count > 0){
            renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: plot.count)
        }

        
       
        
        renderEncoder?.endEncoding()
        commandBuffer?.present(currentDrawable)
        commandBuffer?.commit()

        
    }
    
    var switchDirections = false
    
    @objc func update() {

        //render()
        
        
    }
    
    override func didMoveToWindow() {
        super.didMoveToWindow()
        
//        self.displayLink = CADisplayLink(target: self, selector: #selector(update))
//
//        self.displayLink.preferredFramesPerSecond = 60
//        self.displayLink.add(to: RunLoop.main, forMode: .default)
//        render()
    }
    
    
}


class iconController: UIViewController {
    
    var mView: iconCAView!
    var compare: Bool = false
    var magnify: Bool = true
    init(){
        super.init(nibName: nil, bundle: nil)
        //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]
        mView = iconCAView(frame: CGRectMake(0, 0, 25, 25))
        mView.prepareForRender()
        mView.render()
        self.view.addSubview(mView)
        


    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]
//        mView.prepareForRender()
//
//        mView.render(barData: barData, barDataCompare: nil, POLin: 100, POLComp: false)
    }

  
}

//Using the JSON method to get scores
func getScoresFromJSON() -> [Int]?{
    do {
        // Get the URL for the app's documents directory
        let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
        
        // Append the file name "session.json" to the documents directory URL
        let fileURL = documentsURL.appendingPathComponent("session.json")
        
        // Load JSON data from the file in the documents directory
        let data = try Data(contentsOf: fileURL)
        
        // Parse the JSON data
        if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
            // Extract "scores" array from JSON
            if let scores = json["scores"] as? [Int] {
                if manualScores == .low {
                    return [70,100,15,85,45,84,20]
                } else if manualScores == .medium{
                    return [70,35,15,75,45,84,30]
                } else if manualScores == .medium2{
                    return [70,35,15,18,45,74,30]
                } else if manualScores == .medium3{
                    return [70,35,25,35,45,84,32]
                } else if manualScores == .high {
                    return [100,77,75,85,72,84,76]
                } else {
                    return scores
                }
                //return scores
            }
        }
    } catch {
        print("Error loading JSON: \(error)")
    }
    return nil
}
//Using the JSON method to get previous scores
func getPreviousScoresFromJSON() -> [Int]?{
    if let url = Bundle.main.url(forResource: "previousSession", withExtension: "json") {
        do {
            let data = try Data(contentsOf: url)
            //Parse the JSON data
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                // Extract "Scores" array from JSOn
                if let scores = json["scores"] as? [Int] {
                    return scores
                }
            }
        } catch {
            print("Error loading JSON: \(error)")
        }
    }
    return nil
}
class metalViewController: UIViewController {

    var mView: MetalCAView!
    var compare: Bool = false
    var magnify: Bool = true
    init(){
        super.init(nibName: nil, bundle: nil)
        let barData = getScoresFromJSON()!
        //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]
        mView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
        mView.prepareForRender()

        mView.render(barData: barData, barDataCompare: nil, POLin: 100, POLComp: false, POLin1: 0, median: 0, mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
        self.view.addSubview(mView)
        


    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let barData = getScoresFromJSON()!
        //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]
//        mView.prepareForRender()
//        
//        mView.render(barData: barData, barDataCompare: nil, POLin: 100, POLComp: false)
    }
    
    func setCompare(compare: Bool){
        self.compare = compare
        
        if(self.compare == true){
            let barData = getPreviousScoresFromJSON()!
            //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]
            self.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()

            newView.render(barData: barData, barDataCompare: nil, POLin: 100, POLComp: false, POLin1: 0, median: 0, mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
            self.view.addSubview(newView)
        } else {
            let barData = getScoresFromJSON()!
            let barDataCompare = getPreviousScoresFromJSON()!
            self.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))

            newView.prepareForRender()
            newView.render(barData: barData, barDataCompare: barDataCompare, POLin: 100, POLComp: false, POLin1: 0, median: 0, mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
            self.view.addSubview(newView)
        }
        
    }
    
    func setMagnify(magnify: Bool){
        self.magnify = magnify
        
        if(self.compare == true){
            let barData = getPreviousScoresFromJSON()!
            //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]
            self.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()
            newView.render(barData: barData, barDataCompare: nil, POLin: 100, POLComp: false, POLin1: 0, median: 0,mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
            self.view.addSubview(newView)
        } else {
            let barData = getScoresFromJSON()!
            let barDataCompare = getPreviousScoresFromJSON()!
            self.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()
            newView.render(barData: barData, barDataCompare: barDataCompare, POLin: 100, POLComp: false, POLin1: 0, median: 0,mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
            self.view.addSubview(newView)
        }
        
    }
    
    func updatePOLin(POLin: Int, POLComp: Bool, POLin1: Int) {
        
        if(self.compare == true){
            let barData = getScoresFromJSON()!
            //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]
            self.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()
            newView.render(barData: barData, barDataCompare: nil, POLin: POLin, POLComp: POLComp, POLin1: POLin1, median: 0, mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
            self.view.addSubview(newView)
        } else {
            let barData = getScoresFromJSON()!
            let barDataCompare = getPreviousScoresFromJSON()!
            self.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()
            newView.render(barData: barData, barDataCompare: barDataCompare, POLin: POLin, POLComp: POLComp, POLin1: POLin1, median: 0, mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
            self.view.addSubview(newView)
        }
        

    }
}

class scatMetalViewController: UIViewController {
    
    var mView: MetalCAView!
    var compare: Bool = false
    var magnify: Bool = true
    init(){
        super.init(nibName: nil, bundle: nil)
        let barData = getScoresFromJSON()!
        //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]
        mView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
        mView.prepareForRender()

        mView.render(barData: barData, barDataCompare: nil, POLin: 100, POLComp: false, POLin1: 0, median: 0,mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
        self.view.addSubview(mView)
        


    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let barData = getScoresFromJSON()!
        //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]
//        mView.prepareForRender()
//
//        mView.render(barData: barData, barDataCompare: nil, POLin: 100, POLComp: false)
    }
    
    func setCompare(compare: Bool){
        self.compare = compare
        
        if(self.compare == true){
            let barData = getScoresFromJSON()!
            //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]
            self.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()

            newView.render(barData: barData, barDataCompare: nil, POLin: 100, POLComp: false, POLin1: 0, median: 0,mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
            self.view.addSubview(newView)
        } else {
            let barData = getScoresFromJSON()!
            let barDataCompare = getPreviousScoresFromJSON()!
            self.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()
            newView.render(barData: barData, barDataCompare: barDataCompare, POLin: 100, POLComp: false, POLin1: 0, median: 0,mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
            self.view.addSubview(newView)
        }
        
    }
    
    func updatePOLin(POLin: Int, POLComp: Bool, POLin1: Int) {
        
        if(self.compare == true){
            let barData = getScoresFromJSON()!
            //let barDataCompare = [85, 75, 92, 95, 84, 84, 81]
            self.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()

            newView.render(barData: barData, barDataCompare: nil, POLin: POLin, POLComp: POLComp, POLin1: POLin1, median: 0,mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
            self.view.addSubview(newView)
        } else {
            let barData = getScoresFromJSON()!
            let barDataCompare = getPreviousScoresFromJSON()!
            self.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()

            newView.render(barData: barData, barDataCompare: barDataCompare, POLin: POLin, POLComp: POLComp, POLin1: POLin1, median: 0, mean: 0, std: 0, vari: 0, magnify: magnify, medianChecked: true, meanChecked: true, variChecked: true)
            self.view.addSubview(newView)
        }
        

    }
}
//bar controller
struct controller: UIViewControllerRepresentable {
    
    var mViewController = metalViewController()
    var compare: Bool
    var POLin: Int
    var POLcomp: Bool
    var POLin1: Int
    var median: Int
    var mean: Int
    var std: Int
    var vari: Int
    var magnify: Bool
    var medianChecked: Bool
    var meanChecked: Bool
    var variChecked: Bool
    
    class Coordinator: NSObject {
        
    }
    
    func makeCoordinator() -> Coordinator {
        return Coordinator()
    }
    
    func makeUIViewController(context: Context) -> some UIViewController {
        return self.mViewController
    }
    
    func getScoresFromJSON() -> [Int]?{
        do {
            // Get the URL for the app's documents directory
            let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
            
            // Append the file name "session.json" to the documents directory URL
            let fileURL = documentsURL.appendingPathComponent("session.json")
            
            // Load JSON data from the file in the documents directory
            let data = try Data(contentsOf: fileURL)
            
            // Parse the JSON data
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                // Extract "scores" array from JSON
                if let scores = json["scores"] as? [Int] {
                    if manualScores == .low {
                        return [70,100,15,85,45,84,20]
                    } else if manualScores == .medium{
                        return [70,35,15,75,45,84,30]
                    } else if manualScores == .medium2{
                        return [70,35,15,18,45,74,30]
                    } else if manualScores == .medium3{
                        return [70,35,25,35,45,84,32]
                    } else if manualScores == .high {
                        return [100,77,75,85,72,84,76]
                    } else {
                        return scores
                    }
                    //return scores
                } else {
                    fatalError()
                }
            }
        } catch {
            print("Error loading JSON: \(error)")
        }
        return nil
    }
    
    func getLowestScore() -> Int {
        let scores = getScoresFromJSON()!
        
        var lowest:Int = 100
        for score in scores{
            if score < lowest {
                lowest = score
            }
        }
        
        return lowest
    }
    
    func getHighestScore() -> Int {
        let scores = getScoresFromJSON()!
        
        var highest:Int = 0
        for score in scores{
            if score > highest {
                highest = score
            }
        }
        
        return highest
        
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
        //
        typealias UIViewControllerType = metalViewController
        if(compare == false){
            //Demonstrates getting the scroes from JSON
            let barData = getScoresFromJSON()!
            
            mViewController.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()

            newView.render(barData: barData, barDataCompare: nil, POLin: POLin, POLComp: POLcomp, POLin1: POLin1, median: median, mean: mean, std: std, vari: vari, magnify: magnify, medianChecked: medianChecked, meanChecked: meanChecked, variChecked: variChecked)
            uiViewController.view = newView
        } else {

            let barData = getScoresFromJSON()!
            let barDataCompare = getPreviousScoresFromJSON()!
            mViewController.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = MetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()

            newView.render(barData: barData, barDataCompare: barDataCompare, POLin: POLin, POLComp: POLcomp, POLin1: POLin1, median: median, mean: mean, std: std, vari: vari, magnify: magnify, medianChecked: medianChecked, meanChecked: meanChecked, variChecked: variChecked)
            uiViewController.view = newView
        }
    }
}


struct scatController: UIViewControllerRepresentable {
    
    var mViewController = scatMetalViewController()
    var compare: Bool
    var POLin: Int
    var POLcomp: Bool
    var POLin1: Int
    var median: Int
    var customData : [Int]?
    var mean: Int
    var std: Int
    var vari: Int
    var magnify: Bool
    var medianChecked: Bool
    var meanChecked: Bool
    var variChecked: Bool
    
    class Coordinator: NSObject {
        
    }
    
    func makeCoordinator() -> Coordinator {
        return Coordinator()
    }
    
    func makeUIViewController(context: Context) -> some UIViewController {
        return self.mViewController
    }
    
    //Using the JSON method to get scores
    func getScoresFromJSON() -> [Int]?{
        do {
            // Get the URL for the app's documents directory
            let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
            
            // Append the file name "session.json" to the documents directory URL
            let fileURL = documentsURL.appendingPathComponent("session.json")
            
            // Load JSON data from the file in the documents directory
            let data = try Data(contentsOf: fileURL)
            
            // Parse the JSON data
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                // Extract "scores" array from JSON
                if let scores = json["scores"] as? [Int] {
                    if manualScores == .low {
                        return [70,100,15,85,45,84,20]
                    } else if manualScores == .medium{
                        return [70,35,15,75,45,84,30]
                    } else if manualScores == .medium2{
                        return [70,35,15,18,45,74,30]
                    } else if manualScores == .medium3{
                        return [70,35,25,35,45,84,32]
                    } else if manualScores == .high {
                        return [100,77,75,85,72,84,76]
                    } else {
                        return scores
                    }
                    //return scores
                } else {
                    fatalError()
                }
            }
        } catch {
            print("Error loading JSON: \(error)")
        }
        return nil
    }
    //Using the JSON method to get previous scores
    func getPreviousScoresFromJSON() -> [Int]?{
        if let url = Bundle.main.url(forResource: "previousSession", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                //Parse the JSON data
                if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                    // Extract "Scores" array from JSOn
                    if let scores = json["scores"] as? [Int] {
                        return scores
                    }
                }
            } catch {
                print("Error loading JSON: \(error)")
            }
        }
        return nil
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
        //
        print("Render update updateUIView Scat \(medianChecked)")

        typealias UIViewControllerType = scatMetalViewController

        if(compare == false){
            //Demonstrates getting the scroes from JSON
            let barData = getScoresFromJSON()!
            
            mViewController.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = scatMetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()

            newView.render(barData: barData, barDataCompare: nil, POLin: POLin, POLComp: POLcomp, POLin1: POLin1, median: median, mean: mean, std: std, vari: vari, magnify: magnify, medianChecked: medianChecked, meanChecked: meanChecked, variChecked: variChecked)
            uiViewController.view = newView
        } else {

            let barData =  getScoresFromJSON()!
            let barDataCompare = getPreviousScoresFromJSON()
            mViewController.view.subviews.forEach { $0.removeFromSuperview() }
            var newView = scatMetalCAView(frame: CGRectMake(0, 0, UIScreen.main.bounds.width - 50 - 160, (UIScreen.main.bounds.width - 50 - 160) / 2.0))
            newView.prepareForRender()
            newView.render(barData: barData, barDataCompare: barDataCompare, POLin: POLin, POLComp: POLcomp, POLin1: POLin1, median: median, mean: mean, std: std, vari: vari, magnify: magnify, medianChecked: medianChecked, meanChecked: meanChecked, variChecked: variChecked)
            uiViewController.view = newView
        }
    }
}




struct Shapes {
    var position: simd_float3
    var color: simd_float4
}

//struct OutData {
//    var position: vector_float4
//    var color: vector_float4
//}

class MetalCAView: UIView {
    @EnvironmentObject var sessionViewModel: SessionViewModel

    
    var device: MTLDevice!
    var commandQueue: MTLCommandQueue!
    var renderPipelineState: MTLRenderPipelineState!
    var texture: MTLTexture!
    var depthTexture: MTLTexture!
    var pixelFormat: MTLPixelFormat = .bgra8Unorm
    var drawableRenderDescriptor: MTLRenderPassDescriptor!
    var viewportSize: vector_int2 = .init(0,0)
    var frameNumber: Int = 0
    var metalLayer: CAMetalLayer!
    //var displayLink: CAMetalDisplayLink!
    var displayLink: CADisplayLink!
    
    var depthState: MTLDepthStencilState!
    
    //Required for iOS Metal Layer Backing
    override class var layerClass: AnyClass {
        return CAMetalLayer.self
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initWithFrame(frame)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    convenience init() {
        self.init(frame: CGRect.zero)
    }
    
    func initWithFrame(_ frameRect: CGRect) {
        super.frame = frameRect
        pixelFormat = .bgra8Unorm
        metalLayer = layer as? CAMetalLayer //Make the layer's backing store a CAMetal Layer
        /*
         You can use a delegate object to provide the layer’s contents, handle the layout of any sublayers, and provide custom actions in response to layer-related changes.
         */
        metalLayer.delegate = self
        viewportSize.x = Int32(frameRect.size.width)
        viewportSize.y = Int32(frameRect.size.height)
        metalLayer.drawableSize = CGSize(width: CGFloat(viewportSize.x), height: CGFloat(viewportSize.y))
        metalLayer.pixelFormat = pixelFormat
        frameNumber = 0
        prepareForRender()
    }
    
    //Using the JSON method to get scores
    func getScoresFromJSON() -> [Int]?{
        do {
            // Get the URL for the app's documents directory
            let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
            
            // Append the file name "session.json" to the documents directory URL
            let fileURL = documentsURL.appendingPathComponent("session.json")
            
            // Load JSON data from the file in the documents directory
            let data = try Data(contentsOf: fileURL)
            
            // Parse the JSON data
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                // Extract "scores" array from JSON
                if let scores = json["scores"] as? [Int] {
                    if manualScores == .low {
                        return [70,100,15,85,45,84,20]
                    } else if manualScores == .medium{
                        return [70,35,15,75,45,84,30]
                    } else if manualScores == .medium2{
                        return [70,35,15,18,45,74,30]
                    } else if manualScores == .medium3{
                        return [70,35,25,35,45,84,32]
                    } else if manualScores == .high {
                        return [100,77,75,85,72,84,76]
                    } else {
                        return scores
                    }
                    //return scores
                }
            }
        } catch {
            print("Error loading JSON: \(error)")
        }
        
        
        return nil
    }
    
    func getLowestScore() -> Int {
        let scores = getScoresFromJSON()!
        
        var lowest:Int = 100
        for score in scores{
            if score < lowest {
                lowest = score
            }
        }
        
        return lowest
        
    }
    func getLowestScoreRound() -> Int {
        let scores = getScoresFromJSON()!
        
        var lowest:Int = 100
        for score in scores{
            if score < lowest {
                lowest = score
            }
        }
        
        var lowestExact = lowest
        
        while(lowest % 10 != 0){
            lowest -= 1
        }
        
        if(lowestExact == lowest && lowest != 0){
            lowest -= 5
        }
        
        return lowest
        
    }
    func getHighestScore() -> Int {
        let scores = getScoresFromJSON()!
        
        var highest:Int = 0
        for score in scores{
            if score > highest {
                highest = score
            }
        }
        
        return highest
        
    }
    func getHighestScoreRound() -> Int {
        let scores = getScoresFromJSON()!
        var highest:Int = 0
        for score in scores{
            if score > highest {
                highest = score
            }
        }
        
        while(highest%10 != 0) {
            highest += 1
        }
        
        return highest
        
    }
    func drawableSizeWillChange(size: CGRect) {
        //print("Size change (\(size.size.width), \(size.size.height))")
        self.frame = size
        viewportSize.x = Int32(size.size.width)
        viewportSize.y = Int32(size.size.height)
    }
    
    func prepareForRender() {
        //Create Device, CommandQueue, Drawable RenderPassDescriptor, Vertex & Fragment functions, RenderPipelineDescriptor and RenderPipelineState.
        device = MTLCreateSystemDefaultDevice()
        metalLayer.device = device
        commandQueue = device.makeCommandQueue()
        
        drawableRenderDescriptor = MTLRenderPassDescriptor()
        //The action stored at the start of a rendering pass for this attatchment
        //The GPU writes a value to every pixel in the attachment at the start of the render pass
        drawableRenderDescriptor.colorAttachments[0].loadAction = MTLLoadAction.clear
        //The action performed at the end of a render pass - The GPU Stores the conteents of the render to the texture
        drawableRenderDescriptor.colorAttachments[0].storeAction = MTLStoreAction.store
        drawableRenderDescriptor.colorAttachments[0].clearColor = MTLClearColorMake(0.9, 0.9, 0.9, 1)
        //drawableRenderDescriptor.sampleCount = 1
        drawableRenderDescriptor.depthAttachment.clearDepth = 1.0
        
        let defaultLibrary = device.makeDefaultLibrary()
        let vertexFunction = defaultLibrary?.makeFunction(name: "vertexFunction")
        let fragmentFunction = defaultLibrary?.makeFunction(name: "fragmentFunction")
        

        
        let renderPipelineDescriptor = MTLRenderPipelineDescriptor()
        renderPipelineDescriptor.sampleCount = 1
        renderPipelineDescriptor.vertexFunction = vertexFunction
        renderPipelineDescriptor.fragmentFunction = fragmentFunction
        renderPipelineDescriptor.colorAttachments[0].pixelFormat = pixelFormat
        //An option that determines whether you can update a buffer's contents before related commands use the buffer (default is mutable)
        //Here, you can modify the buffer's contents
        renderPipelineDescriptor.vertexBuffers[0].mutability = .mutable
        //The pixel format of the attachment that stores depth data.
        renderPipelineDescriptor.depthAttachmentPixelFormat = .depth32Float
        
        //A MTLDepthStencilDescriptor object is used to define a configuration of the depth and stencil stages of a rendering pipeline.
        let depthDescriptor = MTLDepthStencilDescriptor()
        depthDescriptor.depthCompareFunction = MTLCompareFunction.less
        depthDescriptor.isDepthWriteEnabled = true
        depthState = device?.makeDepthStencilState(descriptor: depthDescriptor) //The depth state gets set in the renderencoder before drawing
        
        
        do {
            renderPipelineState = try device.makeRenderPipelineState(descriptor: renderPipelineDescriptor)
        } catch {
            print("Error creating pipeline state: \(error)")
        }
        
        //Set up the depth texture
        let depthTextureDescriptor = MTLTextureDescriptor()
        depthTextureDescriptor.width = Int(viewportSize.x)
        depthTextureDescriptor.height = Int(viewportSize.y)
        depthTextureDescriptor.pixelFormat = .depth32Float
        depthTextureDescriptor.storageMode = .private
        //Options that determine how you can use the texture (by default the property is shaderRead)
        depthTextureDescriptor.usage = .renderTarget
        
        depthTexture = device?.makeTexture(descriptor: depthTextureDescriptor)
        


    }
    
    func render(barData: [Int], barDataCompare: [Int]?, POLin: Int, POLComp: Bool, POLin1: Int, median: Int, mean: Int, std: Int, vari: Int, magnify: Bool, medianChecked: Bool, meanChecked: Bool, variChecked: Bool) {
        //let barData = [93, 98, 95, 98, 95, 100, 73]
        var plot: [Shapes] = []
        var lines: [Shapes] = []

        var medianShape: [Shapes] = []
        var meanShape: [Shapes] = []
        var variShape: [Shapes] = []
        
        let lineColor = vector_float4(0.3,0.3,0.3,0.1)
        
        let medianColor = vector_float4(253 / 255,149 / 255,38 / 255,1.0)
        let meanColor = vector_float4(56 / 255,175 / 255,197 / 255,1.0)
        var variColor = vector_float4(100 / 255,100 / 255,100 / 255,0.1)

        
        var highNorm = (Double(getHighestScoreRound()) / 100.0)
        
        var intHighNorm =  Int(highNorm * 100)
        highNorm = round(highNorm * 100) / 100
        
        
        //Ref lines are drawn with a depth of 0.1.  The depth causes the line to be drawn in the background. A line with a 0.2 or grater depth value would drawn in front of a line with depth 0.1.
        //To draw beind the ref lines, ie for a background fill, the depth can be set the value to < 0.1, or 0.0
        lines.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0,0.9), color: lineColor))
        lines.append(Shapes(position: vector_float3(Float(viewportSize.x),0.0,0.9), color: lineColor))
        
        lines.append(Shapes(position: vector_float3(-Float(viewportSize.x),Float(viewportSize.y - 1),0.9), color: lineColor))
        lines.append(Shapes(position: vector_float3(Float(viewportSize.x),Float(viewportSize.y - 1),0.9), color: lineColor))
        
        lines.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y - viewportSize.y / 2),0.9), color: lineColor))
        lines.append(Shapes(position: vector_float3(Float(viewportSize.x),-Float(viewportSize.y - viewportSize.y / 2),0.9), color: lineColor))
        
        lines.append(Shapes(position: vector_float3(-Float(viewportSize.x),Float(viewportSize.y - viewportSize.y / 2),0.9), color: lineColor))
        lines.append(Shapes(position: vector_float3(Float(viewportSize.x),Float(viewportSize.y - viewportSize.y / 2),0.9), color: lineColor))
        
        lines.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y + 1),0.9), color: lineColor))
        lines.append(Shapes(position: vector_float3(Float(viewportSize.x),-Float(viewportSize.y + 1),0.9), color: lineColor))
        
        
        

        var variWidth:Float  = 55.0

         
         
        //Point Outlier
        //The metal outlier remover
        var POL: [Shapes] = []
        var POL1: [Shapes] = []
        var POLColor1 = vector_float4(1.0,0.0,0.0,1.0)
        var POLColor2 = vector_float4(0.0,0.0,0.0,1.0)
        
        if(POLComp == true){
            POLColor1 = vector_float4(0.0,0.0,1.0,1.0)
            POLColor2 = vector_float4(0.0,0.0,0.0,1.0)
        }
        
        
        var POLPNorm:Float = Float(POLin)
        var POLPNorm1:Float = Float(POLin1)

        var POLPercentage: Float = (Float(POLPNorm)/100.0)
        var POLPercentage1: Float = (Float(POLPNorm1)/100.0)

        var POLPosition:Float = -Float(viewportSize.y) + POLPercentage * Float(viewportSize.y * 2)
        var POLPosition1:Float = -Float(viewportSize.y) + POLPercentage1 * Float(viewportSize.y * 2)

        var POLHeight: Float = 15.0
        
        
        var lowestScore = getLowestScoreRound()
        var highestScore = getHighestScoreRound()
        print("Bar magnify info", magnify, highestScore, lowestScore)

        if (magnify && highestScore - lowestScore > 3 && lowestScore != 0 && highestScore != 100) { //magnify top & bottom
        
            
            //Magnify top and bottom together
            
            let lowNorm:Float = (Float(getLowestScoreRound()) / 100.0)

            POLPNorm = POLPercentage - lowNorm
            POLPNorm1 = POLPercentage1 - lowNorm

            POLPNorm = POLPNorm / (Float(1.0 - lowNorm) - Float((1.0 - highNorm)))
            POLPNorm1 = POLPNorm1 / (Float(1.0 - lowNorm) - Float((1.0 - highNorm)))
            

            //account for POLPNorm = 0 being visible


            if POLin1 == 0 {
                POLPosition1 -= 100
            }
            
            if POLin == 100 {
                POLPosition += 100
            }

            POLPosition =  -Float(viewportSize.y ) + Float(POLPNorm * 2) * Float(viewportSize.y)
            POLPosition1 =  -Float(viewportSize.y ) + Float(POLPNorm1 * 2) * Float(viewportSize.y)


            //0.01 allows POL to be drawn in front of everything drawn in .1 incrementing depth scale, and allow a 'most-front' depth to exist.
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor1))

            
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor1))

            
            
        } else if (magnify && highestScore - lowestScore > 3 && lowestScore == 0) { //magnify top & not bottom
            

            
            POLPNorm = POLPercentage //- highNorm
            POLPNorm1 = POLPercentage1
            

            POLPNorm = POLPNorm / Float(highNorm)
            POLPNorm1 = POLPNorm1 / Float(highNorm)
            
            
            //account for POLPNorm = 0 being visible



            if POLPNorm1 == 0 {
                POLPNorm1 = -1

            }


            POLPosition =  -Float(viewportSize.y ) + Float(POLPNorm * 2) * Float(viewportSize.y)
            POLPosition1 =  -Float(viewportSize.y ) + Float(POLPNorm1 * 2) * Float(viewportSize.y)

            if POLin1 == 0 {
                POLPosition1 -= 100
            }
            
            if POLin == 100 {
                POLPosition += 100
            }
            
            //0.01 allows POL to be drawn in front of everything drawn in .1 incrementing depth scale, and allow a 'most-front' depth to exist.
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor1))

            
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor1))

            
            
        } else if (magnify && highestScore - lowestScore > 3 && highestScore == 100) { //magnify bottom & not top
            
            //POL medium case
            
            
            let lowNorm:Float = (Float(getLowestScoreRound()) / 100.0)

            POLPNorm = POLPercentage - lowNorm
            POLPNorm1 = POLPercentage1 - lowNorm

            
            POLPNorm = POLPNorm / Float(1.0 - lowNorm)
            POLPNorm1 = POLPNorm1 / Float(1.0 - lowNorm)

            
            //account for POLPNorm = 0 being visible


            if POLPNorm1 == 0 {
                POLPNorm1 = -1

            }
            if POLin1 == 0 {
                POLPosition1 -= 100
            }
            
            if POLin == 100 {
                POLPosition += 100
            }

            POLPosition =  -Float(viewportSize.y ) + Float(POLPNorm * 2) * Float(viewportSize.y)
            POLPosition1 =  -Float(viewportSize.y ) + Float(POLPNorm1 * 2) * Float(viewportSize.y)


            
            //0.01 allows POL to be drawn in front of everything drawn in .1 incrementing depth scale, and allow a 'most-front' depth to exist.
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor1))

            
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor1))

            
            
        }else {
            // no magnify
            //0.01 allows POL to be drawn in front of everything drawn in .1 incrementing depth scale, and allow a 'most-front' depth to exist.
            
            
            if POLin1 == 0 {
                POLPosition1 -= 100
            }
            
            if POLin == 100 {
                POLPosition += 100
            }
            
            
            
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition,0.01), color: POLColor1))
            
            var POLPNorm1:Int = POLin1
            var POLPercentage1: Float = (Float(POLPNorm1)/100.0)
            var POLPosition1:Float = -Float(viewportSize.y) + POLPercentage1 * Float(viewportSize.y * 2) - POLHeight
            //0.01 allows POL to be drawn in front of everything drawn in .1 incrementing depth scale, and allow a 'most-front' depth to exist.
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0 + POLPosition1,0.01), color: POLColor1))
            

        }


        

        //Use POLin outlier
        
        var barDataOutlier: [Int] = []
        var barDataCompareOutlier: [Int] = []
        var selectedPoints: [Int] = []
        
        
        if (POLComp == false) {
            
            for i in 0..<barData.count {
                if barData[i] <= POLin && barData[i] >= POLin1 {
                    barDataOutlier.append(barData[i])
                    selectedPoints.append(i)
                }
                
            }
            
            if (barDataCompare != nil){
                for i in 0..<barDataOutlier.count {
                    barDataCompareOutlier.append(barDataCompare![selectedPoints[i]])
                }
            }
        } else {
            if (barDataCompare != nil){
                
                for i in 0..<barDataCompare!.count {
                    if barDataCompare![i] <= POLin && barDataCompare![i] >= POLin1 {
                        barDataCompareOutlier.append(barDataCompare![i])
                        selectedPoints.append(i)
                    }
                    
                }
            } else {
                print("Be sure to set the compare array if using compare-first mode.")
            }
            
            for i in 0..<barDataCompareOutlier.count {
                barDataOutlier.append(barData[selectedPoints[i]])
            }
            
            
        }
        
        


        for MOTScoreIndex in 0..<barDataOutlier.count {
            //An indeterminate spacer, set to zero to fill the whole viewport
            let spacer = 0.03
        
            //The width of a bar point
            //Multiply by two, as we span from -1->0 then 0->1
            //In normalized space
            //Then recaluclated based on the viewport's size
            var widthNorm = (1.0 / Double(barDataOutlier.count)) * 2 - spacer
            var width = widthNorm * Double(viewportSize.x)
            
            //We need to fit 2x more bars on the graph when in compare mode
            if(barDataCompare != nil) {
                widthNorm = (1.0 / Double(barDataCompareOutlier.count)) * 2 - spacer
                widthNorm = widthNorm / 2.0 //So we divide the size by 2
                width = widthNorm * Double(viewportSize.x)
            }
            
        
            //When compare exists, the size of the graph changes, and so should the spacing
            var spaceWidthNorm = Double(0)
            if(barDataCompare != nil) {
                //we need an extra space width of 1 bar graph's width
                //Because now we are adding 2 graphs in 1 MOTScoreIndex iteration
                //We also add a slight amount of space between the compare graphs
                spaceWidthNorm = widthNorm + 0.01
            }

            //X based on barData parameter
            //Start at the left hand side of the viewport, and make a x point every iteration until at 1/1 * 2 + width
            //Diveide SpaceWidthNorm by 2, as coordinates are centered in Metal
            var xNorm = -1.0 + (Double(MOTScoreIndex) / Double(barDataOutlier.count + 0)) * (2.0) + spacer/2
            var x = xNorm * Double(viewportSize.x)
            
            //X-compare
            var xNormCompare: Double?
            var xCompare: Double?
            if( barDataCompare != nil) {
                //+1 becomes +0, as it is carried over
                xNormCompare = -1.0 + (Double(MOTScoreIndex) / Double(barDataCompareOutlier.count)) * (2.0) + spacer/3
                xCompare = xNormCompare! * Double(viewportSize.x)
                
                xNorm = -1.0 + (Double(MOTScoreIndex) / Double(barDataOutlier.count + 0)) * (2.0) + (spaceWidthNorm) + spacer/3
                x = xNorm * Double(viewportSize.x)
            }
            
            var lowestScore = getLowestScoreRound()
            var highestScore = getHighestScoreRound()
            var y:Double = 0.0
            var medianTest:Double = 0.0
            var yCompare:Double? = 0.0
            

            
            //Y based on barData Parameter
            //25%

//
            
            //upper & lower magnify
            if (magnify && highestScore - lowestScore > 3){
                var magnifiedViewport = Double(viewportSize.y)

                if barDataCompare != nil {
                    var scoreNormCompare = Double(barDataCompareOutlier[MOTScoreIndex]) / 100
                    var yNormCompare = scoreNormCompare
                    let lowNormCompare = (Double(getLowestScoreRound()) / 100.0)
                    yNormCompare = yNormCompare - lowNormCompare
                    //HighNorm using original dataset (not highNormCompare)
                    yNormCompare = yNormCompare / Double((Float(1.0 - lowNormCompare) - Float((1.0 - highNorm))))
                    yNormCompare = yNormCompare * 2
                    yCompare = yNormCompare * magnifiedViewport
                }
                

                
                
                //Standard View
                var scoreNorm = Double(barDataOutlier[MOTScoreIndex]) / 100
                if highestScore < 100 {
                    //highestScore += 1
                }
                
                
                
                var yNorm = scoreNorm
                var medianNorm = Double(median) / 100
                
                var meanNorm = Double(mean) / 100
                var stdNorm = Double(mean + std) / 100
                var variNorm = Double(mean + vari) / 100

                //print("yNorm: \(scoreNorm) medianNorm \(medianNorm)")

                
                let lowNorm = (Double(getLowestScoreRound()) / 100.0)
                
                yNorm = yNorm - lowNorm
                medianNorm = medianNorm - lowNorm
                meanNorm = meanNorm - lowNorm
                stdNorm = stdNorm - lowNorm
                variNorm = variNorm - lowNorm

                
                
                
                yNorm = yNorm / Double((Float(1.0 - lowNorm) - Float((1.0 - highNorm))))
                medianNorm = medianNorm / Double((Float(1.0 - lowNorm) - Float((1.0 - highNorm))))
                meanNorm = meanNorm / Double((Float(1.0 - lowNorm) - Float((1.0 - highNorm))))
                stdNorm = stdNorm / Double((Float(1.0 - lowNorm) - Float((1.0 - highNorm))))
                
                variNorm = variNorm / Double((Float(1.0 - lowNorm) - Float((1.0 - highNorm))))

                
           
       
                //var medianTest:Int = 77
                var lowestScoreTest:Float = 70.0
                //medianTest = Int((30.0 / (Float(medianTest) - lowestScoreTest)) * 100.0)
                
                
                var medianSize:Float = 10.0

                
                var meanTest = 25

                yNorm = yNorm * 2
                medianNorm = medianNorm * 2
                meanNorm = meanNorm * 2
                stdNorm = stdNorm * 2
                variNorm = variNorm * 2
                
                var amot:Double = 0.0
                var yNormFull = yNorm
                var medianFull = medianNorm
                
                //yNorm = (1.0 + amot * 2) * yNormFull
                
                y = yNorm * magnifiedViewport
                

                var medianBar = Int(medianNorm * magnifiedViewport)
                var meanBar = Int(meanNorm * magnifiedViewport)
                var stdBar = Int(stdNorm * magnifiedViewport)
                var variBar = Int(variNorm * magnifiedViewport)
                

                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(medianBar), 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(medianBar), 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(medianBar) - medianSize , 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(medianBar) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(medianBar) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(medianBar), 0.1), color: medianColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(meanBar), 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(meanBar), 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(meanBar) - medianSize , 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(meanBar) - medianSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(meanBar) - medianSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(meanBar), 0.1), color: meanColor))
                
                
                
                
                //var variSize: Float = Float(viewportSize.y*2) * (Float(std) / 100.0)
                var variWidth: Float = 20.0
                var variThick: Float = 10.0
                
                //stdBar = abs(stdBar)
                
                
                
                //LHS
                if(MOTScoreIndex == 0){
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 3, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + variThick + 3, -Float(viewportSize.y ) + Float(stdBar), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 3,-Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 3, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + variThick + 3, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + variThick + 3, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    

                    //Top bar
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    
                    
                    //Bottom bar
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    
                    
                    
                    // RHS
                    variColor = vector_float4(200 / 255,200 / 255,200 / 255,0.1)

                    
                    //body bar
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 4, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 4, -Float(viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 4,-Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 4, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 4, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 4, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    
                    
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar) - Int(variThick)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 , -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    
                    
                    
                    //Bottom bar
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar) - Int(variThick)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 , -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    
                    //Top bar
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
    //
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
    //
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)), 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
    //
    //
    //                //Bottom bar
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
    //
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
    //
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)), 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    

                }

    
                if (barDataCompare != nil) {
//                    scoreNorm = Double(barDataCompareOutlier[MOTScoreIndex]) / 100
//
//                    
//                    yNormCompare = scoreNorm
//                    yNormCompare = yNormCompare! + (1.0 - highestScoreNorm)
//
//                    var magnifyTo = 1.0
//                    magnifier = magnifyTo
//                    
//                    yNormCompare = yNormCompare! - (lowestScoreNorm + (1.0 - highestScoreNorm))
//                    magnifyTo = magnifyTo - Float((lowestScoreNorm + (1.0 - highestScoreNorm)))
//                    while(magnifyTo < magnifier) {
//                        magnifyTo = magnifyTo * 1.001
//                        yNormCompare = yNormCompare! * 1.001
//                    }
//                    yNormCompare = yNormCompare! * 2
//                    yCompare = yNormCompare! * magnifiedViewport
                    
                }
            }
            //Lowest magnify only imlementation (currently not in use)
            else if (magnify && highestScore - lowestScore > 3 && false ){
                //Standard View
                var scoreNorm = Double(barDataOutlier[MOTScoreIndex]) / 100
                if lowestScore > 0 {
                    //lowestScore -= 1
                }
                var lowestScoreNorm = (Double(lowestScore) / 100)


                var yNorm = scoreNorm
                var magnifyTo: Double = 1.0
                var magnifier: Double = magnifyTo

                yNorm = yNorm - (lowestScoreNorm)
                magnifyTo = magnifyTo - (lowestScoreNorm)
                
                
                var meanSize:Float = 10.0


                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2) , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2) , 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2)  - meanSize , 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2)  - meanSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2)  - meanSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2) , 0.1), color: meanColor))
                
                
                
                var medianSize:Float = 10.0

                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)), 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)), 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)) - medianSize , 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)), 0.1), color: medianColor))
                
                
                while(magnifyTo < magnifier) {
                    magnifyTo = magnifyTo * 1.001
                    yNorm = yNorm * 1.001
                }
                //The top score

                yNorm = yNorm * 2
    
                var amot:Double = 0.0
                var yNormFull = yNorm
                //yNorm = (1.0 + amot * 2) * yNormFull

                var magnifiedViewport = Double(viewportSize.y)
                y = yNorm * magnifiedViewport
    
                var yNormCompare: Double?
                if (barDataCompare != nil) {
                    yNormCompare = Double(barDataCompareOutlier[MOTScoreIndex]) / 100 * 2
                    
                    var YNormCompareFull = yNormCompare
                    yNormCompare = YNormCompareFull!
                    yCompare = yNormCompare! * Double(viewportSize.y)  - ((amot * 2.0) * Double(viewportSize.y))
                    
    
                }
                
                
            }
            //No magnification
            else {
                
                //Standard View
                
                var yNorm = Double(barDataOutlier[MOTScoreIndex]) / 100 * 2
                var medianNorm = Double(median) / 100 * 2
                var medianMagnified: Float
    
                var amot:Double = 0.0
                var yNormFull = yNorm
                var medianFull = median
                //yNorm = (1.0 + amot * 2) * yNormFull

                y = yNorm * Double(viewportSize.y) - ((amot * 2.0) * Double(viewportSize.y))
                
    
                var yNormCompare: Double?
                if (barDataCompare != nil) {
                    yNormCompare = Double(barDataCompareOutlier[MOTScoreIndex]) / 100 * 2
                    

                    var YNormCompareFull = yNormCompare
                    yNormCompare = YNormCompareFull!
                    yCompare = yNormCompare! * Double(viewportSize.y)  - ((amot * 2.0) * Double(viewportSize.y))
                    
                }
                
                var meanSize:Float = 10.0


                
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0)  , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) , 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0)  - meanSize , 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0)  - meanSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0)  - meanSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) , 0.1), color: meanColor))
                
                
                
                var medianSize:Float = 10.0

                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) ), 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) ), 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0)) - medianSize , 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0)) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) ) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) ), 0.1), color: medianColor))
                
                
                
                
                var meanBar = mean
                var variBar = std
                
                var variSegment =  Float(viewportSize.y*2) * (Float(variBar) / 100.0)
                var meanSegment = Float(viewportSize.y*2) * (Float(mean) / 100.0)
                var variThick: Float = 10.0


                
                variColor = vector_float4(100 / 255,100 / 255,100 / 255,0.1)

                
                if (MOTScoreIndex == 0) {
                    //body bar
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100 - variWidth + variThick - 3, -Float( viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 0 - 3, -Float(viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100 - variWidth + variThick - 3,-Float( viewportSize.y ) + meanSegment - variSegment , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100 - variWidth + variThick - 3, -Float( viewportSize.y )  + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 0 - 3, -Float( viewportSize.y )  + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 0 - 3, -Float( viewportSize.y )  + meanSegment + variSegment, 0.1), color: variColor))
                    
                    
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20, -Float( viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float(viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20,-Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20, -Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float( viewportSize.y )  + meanSegment + variSegment, 0.1), color: variColor))
                    //
                    //
                    //
                    //                //Bottom bar
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20, -Float( viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float(viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20,-Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20, -Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float( viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    //
                    variColor = vector_float4(200 / 255,200 / 255,200 / 255,0.1)

                    
                    //RHS
                    
                    variBar = vari
                    
                    variSegment =  Float(viewportSize.y*2) * (Float(variBar) / 100.0)

                    //body bar
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 0, -Float( viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 0, -Float(viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 0,-Float( viewportSize.y ) + meanSegment - variSegment , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 0, -Float( viewportSize.y )  + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 0, -Float( viewportSize.y )  + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 0, -Float( viewportSize.y )  + meanSegment + variSegment, 0.1), color: variColor))
                    
                    
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float(viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20,-Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y )  + meanSegment + variSegment, 0.1), color: variColor))
                    //
                    //
                    //
                    //                //Bottom bar
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float(viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20,-Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    //
                }
            }

            // Create a unique color for each index of barData
            let color: vector_float4
            
            switch selectedPoints[MOTScoreIndex] {
            case 0:
                color = vector_float4(21 / 255,126 / 255,251 / 255,1.0)
            case 1:
                color = vector_float4(60 / 255,197 / 255,251 / 94 / 255.0,1.0)
            case 2:
                color = vector_float4(253 / 255,149 / 255,38 / 255,1.0)
            case 3:
                color = vector_float4(174 / 255,88 / 255,218 / 255,1.0)
            case 4:
                color = vector_float4(251 / 255,60 / 255,56 / 255,1.0)
            case 5:
                color = vector_float4(56 / 255,175 / 255,197 / 255,1.0)
            case 6:
                color = vector_float4(254 / 255,203 / 255,47 / 255,1.0)
            default:
                color = vector_float4(1,1,1,1)
            }
            //let colorCompare: vector_float4 = vector_float4(0,0,0,1)
            
            let colorCompare: vector_float4 = vector_float4(color.x - 0.5, color.y - 0.5, color.z - 0.5, 1.0)
            let colorCompareShade = vector_float4(0,0,0,0)
            
            //The plot has a depth of 0.2, 0.1 will be drawn behind the plot, 0.3 in front of the plot.
            
            plot.append(Shapes(position: vector_float3(Float(x),-Float(viewportSize.y),0.2), color: color))
            plot.append(Shapes(position: vector_float3(Float(x + width),-Float(viewportSize.y),0.2), color: color))
            plot.append(Shapes(position: vector_float3(Float(x + width),-Float(viewportSize.y) + Float(y),0.2), color: color))
            
            plot.append(Shapes(position: vector_float3(Float(x + width),-Float(viewportSize.y) + Float(y),0.2), color: color))
            
            plot.append(Shapes(position: vector_float3(Float(x),-Float(viewportSize.y) + Float(y),0.2), color: color))
            plot.append(Shapes(position: vector_float3(Float(x),-Float(viewportSize.y),0.2), color: color))
            
            
            if(barDataCompare != nil) {
                
                plot.append(Shapes(position: vector_float3(Float(xCompare!),-Float(viewportSize.y),0.2), color: colorCompareShade))
                plot.append(Shapes(position: vector_float3(Float(xCompare! + width),-Float(viewportSize.y),0.2), color: colorCompareShade))
                plot.append(Shapes(position: vector_float3(Float(xCompare! + width),-Float(viewportSize.y) + Float(yCompare!),0.2), color: color)) //Top right
                
                plot.append(Shapes(position: vector_float3(Float(xCompare! + width),-Float(viewportSize.y) + Float(yCompare!),0.2), color: color)) //Top right
                plot.append(Shapes(position: vector_float3(Float(xCompare!),-Float(viewportSize.y) + Float(yCompare!),0.2), color: colorCompare))
                plot.append(Shapes(position: vector_float3(Float(xCompare!),-Float(viewportSize.y),0.2), color: colorCompareShade))
            }
            
            
            
        }
    

        frameNumber += 1
        metalLayer.drawableSize = CGSize(width: CGFloat(viewportSize.x), height: CGFloat(viewportSize.y))
        
        guard let currentDrawable = metalLayer.nextDrawable() else {
            print("currentDrawable error")
            return
        }
        
        let commandBuffer = commandQueue.makeCommandBuffer()
        
        drawableRenderDescriptor.colorAttachments[0].clearColor = MTLClearColorMake(0.9, 0.9, 0.9, 1)
        drawableRenderDescriptor.colorAttachments[0].texture = currentDrawable.texture //supply the metal shader with the texture in the render descriptor
        drawableRenderDescriptor.depthAttachment.texture = depthTexture!
        let renderEncoder = commandBuffer?.makeRenderCommandEncoder(descriptor: drawableRenderDescriptor)!
        
        //Set states
        renderEncoder?.setRenderPipelineState(renderPipelineState)
        renderEncoder?.setDepthStencilState(depthState)
        
        //ViewPort size must be set before the quad and triangle
        renderEncoder?.setVertexBytes(&viewportSize, length: MemoryLayout<vector_int2>.size, index: 1)
        
        renderEncoder?.setVertexBytes(plot, length: MemoryLayout<Shapes>.size * plot.count, index: 0)
        
        if(plot.count > 0){
            renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: plot.count)
        }

        
        
        renderEncoder?.setVertexBytes(lines, length: MemoryLayout<Shapes>.size * lines.count, index: 0)
        renderEncoder?.drawPrimitives(type: .line, vertexStart: 0, vertexCount: lines.count)
        

        renderEncoder?.setVertexBytes(POL, length: MemoryLayout<Shapes>.size * POL.count, index: 0)
        renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: POL.count)
        
        
        if POL1.count > 0 {
            renderEncoder?.setVertexBytes(POL1, length: MemoryLayout<Shapes>.size * POL1.count, index: 0)
            renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: POL1.count)
            
        }

        
        if medianShape.count != 0 && medianChecked == true{
            renderEncoder?.setVertexBytes(medianShape, length: MemoryLayout<Shapes>.size * medianShape.count, index: 0)
            renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: medianShape.count)
        }
        if meanShape.count != 0 && meanChecked == true {
            renderEncoder?.setVertexBytes(meanShape, length: MemoryLayout<Shapes>.size * meanShape.count, index: 0)
            renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: meanShape.count)
        }

        if variShape.count != 0 && variChecked == true{
            renderEncoder?.setVertexBytes(variShape, length: MemoryLayout<Shapes>.size * variShape.count, index: 0)
            renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: variShape.count)
        }

        
        
        renderEncoder?.endEncoding()
        commandBuffer?.present(currentDrawable)
        commandBuffer?.commit()

        
    }
    
    var switchDirections = false
    
    @objc func update() {

        //render()
        
        
    }
    
    override func didMoveToWindow() {
        super.didMoveToWindow()
        
//        self.displayLink = CADisplayLink(target: self, selector: #selector(update))
//
//        self.displayLink.preferredFramesPerSecond = 60
//        self.displayLink.add(to: RunLoop.main, forMode: .default)
//        render()
    }
    
    
}


class scatMetalCAView: UIView {
    var device: MTLDevice!
    var commandQueue: MTLCommandQueue!
    var renderPipelineState: MTLRenderPipelineState!
    var texture: MTLTexture!
    var depthTexture: MTLTexture!
    var pixelFormat: MTLPixelFormat = .bgra8Unorm
    var drawableRenderDescriptor: MTLRenderPassDescriptor!
    var viewportSize: vector_int2 = .init(0,0)
    var frameNumber: Int = 0
    var metalLayer: CAMetalLayer!
    //var displayLink: CAMetalDisplayLink!
    var displayLink: CADisplayLink!
    
    var depthState: MTLDepthStencilState!
    
    //Required for iOS Metal Layer Backing
    override class var layerClass: AnyClass {
        return CAMetalLayer.self
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initWithFrame(frame)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    convenience init() {
        self.init(frame: CGRect.zero)
    }
    
    func initWithFrame(_ frameRect: CGRect) {
        super.frame = frameRect
        pixelFormat = .bgra8Unorm
        metalLayer = layer as? CAMetalLayer //Make the layer's backing store a CAMetal Layer
        /*
         You can use a delegate object to provide the layer’s contents, handle the layout of any sublayers, and provide custom actions in response to layer-related changes.
         */
        metalLayer.delegate = self
        viewportSize.x = Int32(frameRect.size.width)
        viewportSize.y = Int32(frameRect.size.height)
        metalLayer.drawableSize = CGSize(width: CGFloat(viewportSize.x), height: CGFloat(viewportSize.y))
        metalLayer.pixelFormat = pixelFormat
        frameNumber = 0
        prepareForRender()
    }
    
    func drawableSizeWillChange(size: CGRect) {
        //print("Size change (\(size.size.width), \(size.size.height))")
        self.frame = size
        viewportSize.x = Int32(size.size.width)
        viewportSize.y = Int32(size.size.height)
    }
    func getLowestScore() -> Int {
        let scores = getScoresFromJSON()!
        
        var lowest:Int = 100
        for score in scores{
            if score < lowest {
                lowest = score
            }
        }
        
        return lowest
        
    }
    func getLowestScoreRound() -> Int {
        let scores = getScoresFromJSON()!
        print("Scores1: ", scores)
        var lowest:Int = 100
        for score in scores{
            if score < lowest {
                lowest = score
            }
        }
        
        var lowestExact = lowest
        
        while(lowest % 10 != 0){
            lowest -= 1
        }
        
        if(lowestExact == lowest && lowest != 0){
            lowest -= 5
        }
        
        return lowest
        
    }
    func getHighestScore() -> Int {
        let scores = getScoresFromJSON()!
        
        var highest:Int = 0
        for score in scores{
            if score > highest {
                highest = score
            }
        }
        
        return highest
        
    }
    func getHighestScoreRound() -> Int {
        let scores = getScoresFromJSON()!
        var highest:Int = 0
        for score in scores{
            if score > highest {
                highest = score
            }
        }
        
        while(highest%10 != 0) {
            highest += 1
        }
        
        return highest
        
    }
    func prepareForRender() {
        //Create Device, CommandQueue, Drawable RenderPassDescriptor, Vertex & Fragment functions, RenderPipelineDescriptor and RenderPipelineState.
        device = MTLCreateSystemDefaultDevice()
        metalLayer.device = device
        commandQueue = device.makeCommandQueue()
        
        drawableRenderDescriptor = MTLRenderPassDescriptor()
        //The action stored at the start of a rendering pass for this attatchment
        //The GPU writes a value to every pixel in the attachment at the start of the render pass
        drawableRenderDescriptor.colorAttachments[0].loadAction = MTLLoadAction.clear
        //The action performed at the end of a render pass - The GPU Stores the conteents of the render to the texture
        drawableRenderDescriptor.colorAttachments[0].storeAction = MTLStoreAction.store
        drawableRenderDescriptor.colorAttachments[0].clearColor = MTLClearColorMake(0.9, 0.9, 0.9, 1)
        //drawableRenderDescriptor.sampleCount = 1
        drawableRenderDescriptor.depthAttachment.clearDepth = 1.0
        
        let defaultLibrary = device.makeDefaultLibrary()
        let vertexFunction = defaultLibrary?.makeFunction(name: "vertexFunction")
        let fragmentFunction = defaultLibrary?.makeFunction(name: "fragmentFunction")
        

        
        let renderPipelineDescriptor = MTLRenderPipelineDescriptor()
        renderPipelineDescriptor.sampleCount = 1
        renderPipelineDescriptor.vertexFunction = vertexFunction
        renderPipelineDescriptor.fragmentFunction = fragmentFunction
        renderPipelineDescriptor.colorAttachments[0].pixelFormat = pixelFormat
        //An option that determines whether you can update a buffer's contents before related commands use the buffer (default is mutable)
        //Here, you can modify the buffer's contents
        renderPipelineDescriptor.vertexBuffers[0].mutability = .mutable
        //The pixel format of the attachment that stores depth data.
        renderPipelineDescriptor.depthAttachmentPixelFormat = .depth32Float
        
        //A MTLDepthStencilDescriptor object is used to define a configuration of the depth and stencil stages of a rendering pipeline.
        let depthDescriptor = MTLDepthStencilDescriptor()
        depthDescriptor.depthCompareFunction = MTLCompareFunction.less
        depthDescriptor.isDepthWriteEnabled = true
        depthState = device?.makeDepthStencilState(descriptor: depthDescriptor) //The depth state gets set in the renderencoder before drawing
        
        
        do {
            renderPipelineState = try device.makeRenderPipelineState(descriptor: renderPipelineDescriptor)
        } catch {
            print("Error creating pipeline state: \(error)")
        }
        
        //Set up the depth texture
        let depthTextureDescriptor = MTLTextureDescriptor()
        depthTextureDescriptor.width = Int(viewportSize.x)
        depthTextureDescriptor.height = Int(viewportSize.y)
        depthTextureDescriptor.pixelFormat = .depth32Float
        depthTextureDescriptor.storageMode = .private
        //Options that determine how you can use the texture (by default the property is shaderRead)
        depthTextureDescriptor.usage = .renderTarget
        
        depthTexture = device?.makeTexture(descriptor: depthTextureDescriptor)

    }
    
    func render(barData: [Int], barDataCompare: [Int]?, POLin: Int, POLComp: Bool, POLin1: Int, median: Int, mean: Int, std: Int, vari: Int, magnify: Bool, medianChecked: Bool, meanChecked: Bool, variChecked: Bool) {
        
        //let barData = [93, 98, 95, 98, 95, 100, 73]
        var plot: [Shapes] = []
        var lines: [Shapes] = []

        var medianShape: [Shapes] = []
        var meanShape: [Shapes] = []
        var variShape: [Shapes] = []
        
        let lineColor = vector_float4(0.3,0.3,0.3,0.1)
        
        let medianColor = vector_float4(253 / 255,149 / 255,38 / 255,1.0)
        let meanColor = vector_float4(56 / 255,175 / 255,197 / 255,1.0)
        var variColor = vector_float4(100 / 255,100 / 255,100 / 255,0.1)

        
        var highNorm = (Double(getHighestScoreRound()) / 100.0)
        
        var intHighNorm =  Int(highNorm * 100)
        highNorm = round(highNorm * 100) / 100
        
        
        //Ref lines are drawn with a depth of 0.1.  The depth causes the line to be drawn in the background. A line with a 0.2 or grater depth value would drawn in front of a line with depth 0.1.
        //To draw beind the ref lines, ie for a background fill, the depth can be set the value to < 0.1, or 0.0
        lines.append(Shapes(position: vector_float3(-Float(viewportSize.x),0.0,0.9), color: lineColor))
        lines.append(Shapes(position: vector_float3(Float(viewportSize.x),0.0,0.9), color: lineColor))
        
        lines.append(Shapes(position: vector_float3(-Float(viewportSize.x),Float(viewportSize.y - 1),0.9), color: lineColor))
        lines.append(Shapes(position: vector_float3(Float(viewportSize.x),Float(viewportSize.y - 1),0.9), color: lineColor))
        
        lines.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y - viewportSize.y / 2),0.9), color: lineColor))
        lines.append(Shapes(position: vector_float3(Float(viewportSize.x),-Float(viewportSize.y - viewportSize.y / 2),0.9), color: lineColor))
        
        lines.append(Shapes(position: vector_float3(-Float(viewportSize.x),Float(viewportSize.y - viewportSize.y / 2),0.9), color: lineColor))
        lines.append(Shapes(position: vector_float3(Float(viewportSize.x),Float(viewportSize.y - viewportSize.y / 2),0.9), color: lineColor))
        
        lines.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y + 1),0.9), color: lineColor))
        lines.append(Shapes(position: vector_float3(Float(viewportSize.x),-Float(viewportSize.y + 1),0.9), color: lineColor))
        
        
        

        var variWidth:Float  = 55.0

         
         
        //Point Outlier
        //The metal outlier remover
        var POL: [Shapes] = []
        var POL1: [Shapes] = []
        var POLColor1 = vector_float4(1.0,0.0,0.0,1.0)
        var POLColor2 = vector_float4(0.0,0.0,0.0,1.0)
        
        if(POLComp == true){
            POLColor1 = vector_float4(0.0,0.0,1.0,1.0)
            POLColor2 = vector_float4(0.0,0.0,0.0,1.0)
        }
        
        
        var POLPNorm:Float = Float(POLin)
        var POLPNorm1:Float = Float(POLin1)

        var POLPercentage: Float = (Float(POLPNorm)/100.0)
        var POLPercentage1: Float = (Float(POLPNorm1)/100.0)

        var POLPosition:Float = -Float(viewportSize.y) + POLPercentage * Float(viewportSize.y * 2)
        var POLPosition1:Float = -Float(viewportSize.y) + POLPercentage1 * Float(viewportSize.y * 2)

        var POLHeight: Float = 15.0
        
        
        var lowestScore = getLowestScoreRound()
        var highestScore = getHighestScoreRound()
        print("Scat magnify info", magnify, highestScore, lowestScore)
        print("Data: ",barData)
        if (magnify && highestScore - lowestScore > 3 && lowestScore != 0 && highestScore != 100) {
            //Magnify top and bottom together
            print("Mangify top and bottom")
            let lowNorm:Float = (Float(getLowestScoreRound()) / 100.0)

            POLPNorm = POLPercentage - lowNorm
            POLPNorm1 = POLPercentage1 - lowNorm

            POLPNorm = POLPNorm / (Float(1.0 - lowNorm) - Float((1.0 - highNorm)))
            POLPNorm1 = POLPNorm1 / (Float(1.0 - lowNorm) - Float((1.0 - highNorm)))
            

            //account for POLPNorm = 0 being visible


            if POLPNorm1 == 0 {
                POLPNorm1 = -1

            }

            POLPosition =  -Float(viewportSize.y ) + Float(POLPNorm * 2) * Float(viewportSize.y)
            POLPosition1 =  -Float(viewportSize.y ) + Float(POLPNorm1 * 2) * Float(viewportSize.y)


            POLHeight = POLHeight / 2
            
            if POLin1 == 0 {
                POLPosition1 -= 100
            }
            
            if POLin == 100 {
                POLPosition += 100
            }
            
            //0.01 allows POL to be drawn in front of everything drawn in .1 incrementing depth scale, and allow a 'most-front' depth to exist.
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor1))

            
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),-POLHeight + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition1,0.01), color: POLColor1))
            
            
        } else if (magnify && highestScore - lowestScore > 3 && lowestScore == 0) { //magnify top & not bottom
            
            print("Top and not bottom")

            
            POLPNorm = POLPercentage //- highNorm
            POLPNorm1 = POLPercentage1
            

            POLPNorm = POLPNorm / Float(highNorm)
            POLPNorm1 = POLPNorm1 / Float(highNorm)
            
            
            //account for POLPNorm = 0 being visible



            if POLPNorm1 == 0 {
                POLPNorm1 = -1

            }


            POLPosition =  -Float(viewportSize.y ) + Float(POLPNorm * 2) * Float(viewportSize.y)
            POLPosition1 =  -Float(viewportSize.y ) + Float(POLPNorm1 * 2) * Float(viewportSize.y)

            if POLin1 == 0 {
                POLPosition1 -= 100
            }
            
            if POLin == 100 {
                POLPosition += 100
            }
            
            POLHeight = POLHeight / 2
            
            //0.01 allows POL to be drawn in front of everything drawn in .1 incrementing depth scale, and allow a 'most-front' depth to exist.
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor1))

            
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),-POLHeight + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition1,0.01), color: POLColor1))
            
            
            
            
        } else if (magnify && highestScore - lowestScore > 3 && highestScore == 100) { //magnify bottom & not top
            print("Bottom and not top")

            //POL medium case
            
            
            let lowNorm:Float = (Float(getLowestScoreRound()) / 100.0)

            POLPNorm = POLPercentage - lowNorm
            POLPNorm1 = POLPercentage1 - lowNorm

            
            POLPNorm = POLPNorm / Float(1.0 - lowNorm)
            POLPNorm1 = POLPNorm1 / Float(1.0 - lowNorm)

            
            //account for POLPNorm = 0 being visible


            if POLPNorm1 == 0 {
                POLPNorm1 = -1

            }


            POLPosition =  -Float(viewportSize.y ) + Float(POLPNorm * 2) * Float(viewportSize.y)
            POLPosition1 =  -Float(viewportSize.y ) + Float(POLPNorm1 * 2) * Float(viewportSize.y)


            POLHeight = POLHeight / 2
            
            //0.01 allows POL to be drawn in front of everything drawn in .1 incrementing depth scale, and allow a 'most-front' depth to exist.
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor1))

            
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),-POLHeight + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition1,0.01), color: POLColor1))
            
            

            
            
        } else {
            // no magnify
            print("No magnify")

            if POLin1 == 0 {
                POLPosition1 -= 100
            }
            
            if POLin == 100 {
                POLPosition += 100
            }
            
            
            POLHeight = POLHeight / 2

            
            
            //0.01 allows POL to be drawn in front of everything drawn in .1 incrementing depth scale, and allow a 'most-front' depth to exist.
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor1))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor2))
            POL.append(Shapes(position: vector_float3(-Float(viewportSize.x),-POLHeight + POLPosition,0.01), color: POLColor1))


            var POLPNorm1:Int = POLin1
            var POLPercentage1: Float = (Float(POLPNorm1)/100.0)
            var POLPosition1:Float = -Float(viewportSize.y) + POLPercentage1 * Float(viewportSize.y * 2) - POLHeight


            if POLin1 == 0 {
                POLPosition1 -= 100
            }
            
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLHeight * 2 + POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLPosition1,0.01), color: POLColor1))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight * 2 + POLPosition1,0.01), color: POLColor2))
            
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLHeight * 2 + POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(Float(viewportSize.x),POLPosition1,0.01), color: POLColor2))
            POL1.append(Shapes(position: vector_float3(-Float(viewportSize.x),POLPosition1,0.01), color: POLColor1))
            
            

        }



        

        
        //Use POLin outlier
        
        var barDataOutlier: [Int] = []
        var barDataCompareOutlier: [Int] = []
        var selectedPoints: [Int] = []
        
        
        if (POLComp == false) {
            
            for i in 0..<barData.count {
                if barData[i] <= POLin && barData[i] >= POLin1 {
                    barDataOutlier.append(barData[i])
                    selectedPoints.append(i)
                }
                
            }
            
            if (barDataCompare != nil){
                for i in 0..<barDataOutlier.count {
                    barDataCompareOutlier.append(barDataCompare![selectedPoints[i]])
                }
            }
        } else {
            if (barDataCompare != nil){
                
                for i in 0..<barDataCompare!.count {
                    if barDataCompare![i] <= POLin && barDataCompare![i] >= POLin1 {
                        barDataCompareOutlier.append(barDataCompare![i])
                        selectedPoints.append(i)
                    }
                    
                }
            } else {
                print("Be sure to set the compare array if using compare-first mode.")
            }
            
            for i in 0..<barDataCompareOutlier.count {
                barDataOutlier.append(barData[selectedPoints[i]])
            }
            
            
        }
        
        

        for MOTScoreIndex in 0..<barDataOutlier.count {
        
            //An indeterminate spacer, set to zero to fill the whole viewport
            let spacer = 0.03
        
            //The width of a bar point
            //Multiply by two, as we span from -1->0 then 0->1
            //In normalized space
            //Then recaluclated based on the viewport's size
            var widthNorm = (1.0 / Double(barDataOutlier.count)) * 2 - spacer
            var width = widthNorm * Double(viewportSize.x)
            
            //We need to fit 2x more bars on the graph when in compare mode
            if(barDataCompare != nil) {
                widthNorm = (1.0 / Double(barDataCompareOutlier.count)) * 2 - spacer
                widthNorm = widthNorm / 2.0 //So we divide the size by 2
                width = widthNorm * Double(viewportSize.x)
            }
            
        
            //When compare exists, the size of the graph changes, and so should the spacing
            var spaceWidthNorm = Double(0)
            if(barDataCompare != nil) {
                //we need an extra space width of 1 bar graph's width
                //Because now we are adding 2 graphs in 1 MOTScoreIndex iteration
                //We also add a slight amount of space between the compare graphs
                spaceWidthNorm = widthNorm + 0.01
            }

            //X based on barData parameter
            //Start at the left hand side of the viewport, and make a x point every iteration until at 1/1 * 2 + width
            //Diveide SpaceWidthNorm by 2, as coordinates are centered in Metal
            var xNorm = -1.0 + (Double(MOTScoreIndex) / Double(barDataOutlier.count + 0)) * (2.0) + spacer/2
            var x = xNorm * Double(viewportSize.x)
            
            //X-compare
            var xNormCompare: Double?
            var xCompare: Double?
            if( barDataCompare != nil) {
                //+1 becomes +0, as it is carried over
                xNormCompare = -1.0 + (Double(MOTScoreIndex) / Double(barDataCompareOutlier.count)) * (2.0) + spacer/3
                xCompare = xNormCompare! * Double(viewportSize.x)
                
                xNorm = -1.0 + (Double(MOTScoreIndex) / Double(barDataOutlier.count + 0)) * (2.0) + (spaceWidthNorm) + spacer/3
                x = xNorm * Double(viewportSize.x)
            }
            
            var lowestScore = getLowestScoreRound()
            var highestScore = getHighestScoreRound()
            var y:Double = 0.0
            var medianTest:Double = 0.0
            var yCompare:Double? = 0.0
            

            
            //Y based on barData Parameter
            //25%

//
            
            //upper & lower magnify
            
            //upper & lower magnify
            if (magnify && highestScore - lowestScore > 3){
                var magnifiedViewport = Double(viewportSize.y)

                if barDataCompare != nil {
                    var scoreNormCompare = Double(barDataCompareOutlier[MOTScoreIndex]) / 100
                    var yNormCompare = scoreNormCompare
                    let lowNormCompare = (Double(getLowestScoreRound()) / 100.0)
                    yNormCompare = yNormCompare - lowNormCompare
                    //HighNorm using original dataset (not highNormCompare)
                    yNormCompare = yNormCompare / Double((Float(1.0 - lowNormCompare) - Float((1.0 - highNorm))))
                    yNormCompare = yNormCompare * 2
                    yCompare = yNormCompare * magnifiedViewport
                }
                

                
                
                //Standard View
                var scoreNorm = Double(barDataOutlier[MOTScoreIndex]) / 100
                if highestScore < 100 {
                    //highestScore += 1
                }
                
                
                
                var yNorm = scoreNorm
                var medianNorm = Double(median) / 100
                
                var meanNorm = Double(mean) / 100
                var stdNorm = Double(mean + std) / 100
                var variNorm = Double(mean + vari) / 100

                //print("yNorm: \(scoreNorm) medianNorm \(medianNorm)")

                
                let lowNorm = (Double(getLowestScoreRound()) / 100.0)
                
                yNorm = yNorm - lowNorm
                medianNorm = medianNorm - lowNorm
                meanNorm = meanNorm - lowNorm
                stdNorm = stdNorm - lowNorm
                variNorm = variNorm - lowNorm

                
                
                
                yNorm = yNorm / Double((Float(1.0 - lowNorm) - Float((1.0 - highNorm))))
                medianNorm = medianNorm / Double((Float(1.0 - lowNorm) - Float((1.0 - highNorm))))
                meanNorm = meanNorm / Double((Float(1.0 - lowNorm) - Float((1.0 - highNorm))))
                stdNorm = stdNorm / Double((Float(1.0 - lowNorm) - Float((1.0 - highNorm))))
                
                variNorm = variNorm / Double((Float(1.0 - lowNorm) - Float((1.0 - highNorm))))

                
           
       
                //var medianTest:Int = 77
                var lowestScoreTest:Float = 70.0
                //medianTest = Int((30.0 / (Float(medianTest) - lowestScoreTest)) * 100.0)
                
                
                var medianSize:Float = 10.0

                
                var meanTest = 25

                yNorm = yNorm * 2
                medianNorm = medianNorm * 2
                meanNorm = meanNorm * 2
                stdNorm = stdNorm * 2
                variNorm = variNorm * 2
                
                var amot:Double = 0.0
                var yNormFull = yNorm
                var medianFull = medianNorm
                
                //yNorm = (1.0 + amot * 2) * yNormFull
                
                y = yNorm * magnifiedViewport
                

                var medianBar = Int(medianNorm * magnifiedViewport)
                var meanBar = Int(meanNorm * magnifiedViewport)
                var stdBar = Int(stdNorm * magnifiedViewport)
                var variBar = Int(variNorm * magnifiedViewport)
                
                

                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(medianBar), 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(medianBar), 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(medianBar) - medianSize , 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(medianBar) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(medianBar) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(medianBar), 0.1), color: medianColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(meanBar), 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(meanBar), 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(meanBar) - medianSize , 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(meanBar) - medianSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(meanBar) - medianSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(meanBar), 0.1), color: meanColor))
                
                
                
                
                //var variSize: Float = Float(viewportSize.y*2) * (Float(std) / 100.0)
                var variWidth: Float = 20.0
                var variThick: Float = 10.0
                
                //stdBar = abs(stdBar)
                
                
                
                //LHS
                if(MOTScoreIndex == 0){
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 3, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + variThick + 3, -Float(viewportSize.y ) + Float(stdBar), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 3,-Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 3, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + variThick + 3, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + variThick + 3, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    

                    //Top bar
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    
                    
                    //Bottom bar
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    
                    
                    
                    // RHS
                    variColor = vector_float4(200 / 255,200 / 255,200 / 255,0.1)

                    
                    //body bar
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 4, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 4, -Float(viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 4,-Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 4, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 4, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 4, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    
                    
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar) - Int(variThick)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 , -Float( viewportSize.y ) + Float(meanBar) + Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    
                    
                    
                    //Bottom bar
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar) - Int(variThick)), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 , -Float( viewportSize.y ) + Float(meanBar) - Float(abs(variBar - meanBar)), 0.1), color: variColor))
                    
                    //Top bar
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
    //
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
    //
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)), 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) + Float(abs(stdBar - meanBar)), 0.1), color: variColor))
    //
    //
    //                //Bottom bar
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float(viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
    //
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20,-Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
    //
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth - 20, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)), 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar) - Int(variThick)) , 0.1), color: variColor))
    //                variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + variWidth + 20 + variThick, -Float( viewportSize.y ) + Float(meanBar) - Float(abs(stdBar - meanBar)), 0.1), color: variColor))
                    

                }

    
                if (barDataCompare != nil) {
//                    scoreNorm = Double(barDataCompareOutlier[MOTScoreIndex]) / 100
//
//
//                    yNormCompare = scoreNorm
//                    yNormCompare = yNormCompare! + (1.0 - highestScoreNorm)
//
//                    var magnifyTo = 1.0
//                    magnifier = magnifyTo
//
//                    yNormCompare = yNormCompare! - (lowestScoreNorm + (1.0 - highestScoreNorm))
//                    magnifyTo = magnifyTo - Float((lowestScoreNorm + (1.0 - highestScoreNorm)))
//                    while(magnifyTo < magnifier) {
//                        magnifyTo = magnifyTo * 1.001
//                        yNormCompare = yNormCompare! * 1.001
//                    }
//                    yNormCompare = yNormCompare! * 2
//                    yCompare = yNormCompare! * magnifiedViewport
                    
                }
            }
            //Lowest magnify only imlementation (currently not in use)
            else if (magnify && highestScore - lowestScore > 3 && false ){
                //Standard View
                var scoreNorm = Double(barDataOutlier[MOTScoreIndex]) / 100
                if lowestScore > 0 {
                    //lowestScore -= 1
                }
                var lowestScoreNorm = (Double(lowestScore) / 100)


                var yNorm = scoreNorm
                var magnifyTo: Double = 1.0
                var magnifier: Double = magnifyTo

                yNorm = yNorm - (lowestScoreNorm)
                magnifyTo = magnifyTo - (lowestScoreNorm)
                
                
                var meanSize:Float = 10.0


                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2) , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2) , 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2)  - meanSize , 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2)  - meanSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2)  - meanSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) * Float(magnifyTo * 2) , 0.1), color: meanColor))
                
                
                
                var medianSize:Float = 10.0

                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)), 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)), 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)) - medianSize , 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) * Float(magnifyTo * 2)), 0.1), color: medianColor))
                
                
                while(magnifyTo < magnifier) {
                    magnifyTo = magnifyTo * 1.001
                    yNorm = yNorm * 1.001
                }
                //The top score

                yNorm = yNorm * 2
    
                var amot:Double = 0.0
                var yNormFull = yNorm
                //yNorm = (1.0 + amot * 2) * yNormFull

                var magnifiedViewport = Double(viewportSize.y)
                y = yNorm * magnifiedViewport
    
                var yNormCompare: Double?
                if (barDataCompare != nil) {
                    yNormCompare = Double(barDataCompareOutlier[MOTScoreIndex]) / 100 * 2
                    
                    var YNormCompareFull = yNormCompare
                    yNormCompare = YNormCompareFull!
                    yCompare = yNormCompare! * Double(viewportSize.y)  - ((amot * 2.0) * Double(viewportSize.y))
                    
    
                }
                
                
            }
            //No magnification
            else {
                
                //Standard View
                
                var yNorm = Double(barDataOutlier[MOTScoreIndex]) / 100 * 2
                var medianNorm = Double(median) / 100 * 2
                var medianMagnified: Float
    
                var amot:Double = 0.0
                var yNormFull = yNorm
                var medianFull = median
                //yNorm = (1.0 + amot * 2) * yNormFull

                y = yNorm * Double(viewportSize.y) - ((amot * 2.0) * Double(viewportSize.y))
                
    
                var yNormCompare: Double?
                if (barDataCompare != nil) {
                    yNormCompare = Double(barDataCompareOutlier[MOTScoreIndex]) / 100 * 2
                    

                    var YNormCompareFull = yNormCompare
                    yNormCompare = YNormCompareFull!
                    yCompare = yNormCompare! * Double(viewportSize.y)  - ((amot * 2.0) * Double(viewportSize.y))
                    
                }
                
                var meanSize:Float = 10.0


                
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0)  , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) , 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0)  - meanSize , 0.1), color: meanColor))
                
                meanShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0)  - meanSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0)  - meanSize , 0.1), color: meanColor))
                meanShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * (Float(mean) / 100.0) , 0.1), color: meanColor))
                
                
                
                var medianSize:Float = 10.0

                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) ), 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) ), 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x),-Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0)) - medianSize , 0.1), color: medianColor))
                
                medianShape.append(Shapes(position: vector_float3(-Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0)) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) ) - medianSize , 0.1), color: medianColor))
                medianShape.append(Shapes(position: vector_float3(Float(viewportSize.x), -Float(viewportSize.y ) + Float(viewportSize.y*2) * ((Float(median) / 100.0) ), 0.1), color: medianColor))
                
                
                
                
                var meanBar = mean
                var variBar = std
                
                var variSegment =  Float(viewportSize.y*2) * (Float(variBar) / 100.0)
                var meanSegment = Float(viewportSize.y*2) * (Float(mean) / 100.0)
                var variThick: Float = 10.0


                
                variColor = vector_float4(100 / 255,100 / 255,100 / 255,0.1)

                
                if (MOTScoreIndex == 0) {
                    //body bar
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100 - variWidth + variThick - 3, -Float( viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 0 - 3, -Float(viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100 - variWidth + variThick - 3,-Float( viewportSize.y ) + meanSegment - variSegment , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100 - variWidth + variThick - 3, -Float( viewportSize.y )  + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 0 - 3, -Float( viewportSize.y )  + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 0 - 3, -Float( viewportSize.y )  + meanSegment + variSegment, 0.1), color: variColor))
                    
                    
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20, -Float( viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float(viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20,-Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20, -Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float( viewportSize.y )  + meanSegment + variSegment, 0.1), color: variColor))
                    //
                    //
                    //
                    //                //Bottom bar
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20, -Float( viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float(viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20,-Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth - 20, -Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(-Float(viewportSize.x) + 100  - variWidth + 20 + variThick, -Float( viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    //
                    variColor = vector_float4(200 / 255,200 / 255,200 / 255,0.1)
                    
                    
                    //RHS
                    
                    variBar = vari
                    
                    variSegment =  Float(viewportSize.y*2) * (Float(variBar) / 100.0)

                    //body bar
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 0, -Float( viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 0, -Float(viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 0,-Float( viewportSize.y ) + meanSegment - variSegment , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + variThick - 0, -Float( viewportSize.y )  + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 0, -Float( viewportSize.y )  + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 0 - 0, -Float( viewportSize.y )  + meanSegment + variSegment, 0.1), color: variColor))
                    
                    
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float(viewportSize.y ) + meanSegment + variSegment, 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20,-Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick), 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y )  + meanSegment + variSegment - Float(variThick) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y )  + meanSegment + variSegment, 0.1), color: variColor))
                    //
                    //
                    //
                    //                //Bottom bar
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float(viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20,-Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick) , 0.1), color: variColor))
                    
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth - 20, -Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick), 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y ) + meanSegment - variSegment - Float(variThick) , 0.1), color: variColor))
                    variShape.append(Shapes(position: vector_float3(Float(viewportSize.x) - variWidth + 20 + variThick, -Float( viewportSize.y ) + meanSegment - variSegment, 0.1), color: variColor))
                    //
                }
            }

            // Create a unique color for each index of barData
            let color: vector_float4
            
            switch selectedPoints[MOTScoreIndex] {
            case 0:
                color = vector_float4(21 / 255,126 / 255,251 / 255,1.0)
            case 1:
                color = vector_float4(60 / 255,197 / 255,251 / 94 / 255.0,1.0)
            case 2:
                color = vector_float4(253 / 255,149 / 255,38 / 255,1.0)
            case 3:
                color = vector_float4(174 / 255,88 / 255,218 / 255,1.0)
            case 4:
                color = vector_float4(251 / 255,60 / 255,56 / 255,1.0)
            case 5:
                color = vector_float4(56 / 255,175 / 255,197 / 255,1.0)
            case 6:
                color = vector_float4(254 / 255,203 / 255,47 / 255,1.0)
            case 7:
                color = vector_float4(240 / 255,240 / 255, 250                                               / 255,1.0)
            default:
                color = vector_float4(1,1,1,1)
            }
            //let colorCompare: vector_float4 = vector_float4(0,0,0,1)
            
            let colorCompare: vector_float4 = vector_float4(color.x - 0.5, color.y - 0.5, color.z - 0.5, 1.0)
            let colorCompareShade = vector_float4(0,0,0,0)
            
            //The plot has a depth of 0.2, 0.1 will be drawn behind the plot, 0.3 in front of the plot.
            
            var scatSquare:Float  = 20
            
            //y = y - Double(scatSquare / 2)
            plot.append(Shapes(position: vector_float3(Float(x + width/2.0) + scatSquare,-Float(viewportSize.y) + Float(y) + scatSquare,0.2), color: color))
            plot.append(Shapes(position: vector_float3(Float(x + width/2.0) - scatSquare,-Float(viewportSize.y) + Float(y) + scatSquare,0.2), color: color))
            plot.append(Shapes(position: vector_float3(Float(x + width/2.0) + scatSquare,-Float(viewportSize.y) + Float(y) - scatSquare,0.2), color: color))
            
            plot.append(Shapes(position: vector_float3(Float(x + width/2.0) - scatSquare,-Float(viewportSize.y) + Float(y) - scatSquare,0.2), color: color))
            
            plot.append(Shapes(position: vector_float3(Float(x + width/2.0) + scatSquare,-Float(viewportSize.y) + Float(y) - scatSquare,0.2), color: color))
            plot.append(Shapes(position: vector_float3(Float(x + width/2.0) - scatSquare,-Float(viewportSize.y) + Float(y) + scatSquare,0.2), color: color))
            
            
            if(barDataCompare != nil) {
                
               // yCompare = yCompare! - Double(scatSquare)
                
                //yCompare = yCompare! - Double(scatSquare)
                plot.append(Shapes(position: vector_float3(Float(xCompare! + width/2.0),-Float(viewportSize.y) + Float(yCompare!) + scatSquare ,0.2), color: color))
                plot.append(Shapes(position: vector_float3(Float(xCompare! + width/2.0) - scatSquare,-Float(viewportSize.y) + Float(yCompare!) - scatSquare,0.2), color: color))
                plot.append(Shapes(position: vector_float3(Float(xCompare! + width/2.0) + scatSquare,-Float(viewportSize.y) + Float(yCompare!) - scatSquare,0.2), color: color))
//
//                plot.append(Shapes(position: vector_float3(Float(xCompare! + width/2.0) - scatSquare,-Float(viewportSize.y) + Float(yCompare!) - scatSquare,0.2), color: color))
//                
//                plot.append(Shapes(position: vector_float3(Float(xCompare! + width/2.0) + scatSquare,-Float(viewportSize.y) + Float(yCompare!) - scatSquare,0.2), color: color))
//                plot.append(Shapes(position: vector_float3(Float(xCompare! + width/2.0),-Float(viewportSize.y) + Float(yCompare!) + scatSquare,0.2), color: color))
//                
            }
            
            
            
        }
    

        frameNumber += 1
        metalLayer.drawableSize = CGSize(width: CGFloat(viewportSize.x), height: CGFloat(viewportSize.y))
        
        guard let currentDrawable = metalLayer.nextDrawable() else {
            print("currentDrawable error")
            return
        }
        
        let commandBuffer = commandQueue.makeCommandBuffer()
        
        drawableRenderDescriptor.colorAttachments[0].clearColor = MTLClearColorMake(0.9, 0.9, 0.9, 1)
        drawableRenderDescriptor.colorAttachments[0].texture = currentDrawable.texture //supply the metal shader with the texture in the render descriptor
        drawableRenderDescriptor.depthAttachment.texture = depthTexture!
        let renderEncoder = commandBuffer?.makeRenderCommandEncoder(descriptor: drawableRenderDescriptor)!
        
        //Set states
        renderEncoder?.setRenderPipelineState(renderPipelineState)
        renderEncoder?.setDepthStencilState(depthState)
        
        //ViewPort size must be set before the quad and triangle
        renderEncoder?.setVertexBytes(&viewportSize, length: MemoryLayout<vector_int2>.size, index: 1)
        
        renderEncoder?.setVertexBytes(plot, length: MemoryLayout<Shapes>.size * plot.count, index: 0)
        
        if(plot.count > 0){
            renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: plot.count)
        }

        
        
        renderEncoder?.setVertexBytes(lines,  length: MemoryLayout<Shapes>.size * lines.count, index: 0)
        renderEncoder?.drawPrimitives(type: .line, vertexStart: 0, vertexCount: lines.count)
        

        renderEncoder?.setVertexBytes(POL, length: MemoryLayout<Shapes>.size * POL.count, index: 0)
        renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: POL.count)
        
        renderEncoder?.setVertexBytes(POL1, length: MemoryLayout<Shapes>.size * POL1.count, index: 0)
        renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: POL1.count)
        
        if medianShape.count != 0 && medianChecked == true {
            renderEncoder?.setVertexBytes(medianShape, length: MemoryLayout<Shapes>.size * medianShape.count, index: 0)
            renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: medianShape.count)
        }
        
        if meanShape.count != 0 && meanChecked == true {
            
            renderEncoder?.setVertexBytes(meanShape, length: MemoryLayout<Shapes>.size * meanShape.count, index: 0)
            renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: meanShape.count)
        }

        if variShape.count != 0 && variChecked == true{
            
            renderEncoder?.setVertexBytes(variShape, length: MemoryLayout<Shapes>.size * variShape.count, index: 0)
            renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: variShape.count)
        }
        renderEncoder?.endEncoding()
        commandBuffer?.present(currentDrawable)
        commandBuffer?.commit()
        
        
    }
    
    var switchDirections = false
    
    @objc func update() {

        //render()
        
        
    }
    
    override func didMoveToWindow() {
        super.didMoveToWindow()
        
//        self.displayLink = CADisplayLink(target: self, selector: #selector(update))
//
//        self.displayLink.preferredFramesPerSecond = 60
//        self.displayLink.add(to: RunLoop.main, forMode: .default)
//        render()
    }
    
    
}
