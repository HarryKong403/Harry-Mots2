//
//  metalCAView.swift
//  resizableMetalSwiftUI
//
//  Created by Ben Fute on 1/18/24.
//

import Foundation
import UIKit
import Metal
import simd

struct ShapeTri {
    var position: simd_float3
    var color: simd_float4
}

//struct OutData {
//    var position: vector_float4
//    var color: vector_float4
//}

class MetalCAView: UIView {
    var device: MTLDevice!
    var commandQueue: MTLCommandQueue!
    var renderPipelineState: MTLRenderPipelineState!
    var texture: MTLTexture!
    var pixelFormat: MTLPixelFormat = .bgra8Unorm
    var drawableRenderDescriptor: MTLRenderPassDescriptor!
    var viewportSize: vector_int2 = .init(0,0)
    var frameNumber: Int = 0
    var metalLayer: CAMetalLayer!
    //var displayLink: CAMetalDisplayLink!
    var displayLink: CADisplayLink!
    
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
        print("View Initilized")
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
        drawableRenderDescriptor.defaultRasterSampleCount = 0
        drawableRenderDescriptor.depthAttachment.clearDepth = 1.0
        
        let defaultLibrary = device.makeDefaultLibrary()
        let vertexFunction = defaultLibrary?.makeFunction(name: "vertexFunction")
        let fragmentFunction = defaultLibrary?.makeFunction(name: "fragmentFunction")
        

        
        let renderPipelineDescriptor = MTLRenderPipelineDescriptor()
        renderPipelineDescriptor.rasterSampleCount = 1
        renderPipelineDescriptor.vertexFunction = vertexFunction
        renderPipelineDescriptor.fragmentFunction = fragmentFunction
        renderPipelineDescriptor.colorAttachments[0].pixelFormat = pixelFormat
        //An option that determines whether you can update a buffer's contents before related commands use the buffer (default is mutable)
        //Here, you can modify the buffer's contents
        renderPipelineDescriptor.vertexBuffers[0].mutability = .mutable
        
        do {
            renderPipelineState = try device.makeRenderPipelineState(descriptor: renderPipelineDescriptor)
        } catch {
            print("Error creating pipeline state: \(error)")
        }
        
        
        
        print("Prepared for render (Created Device, CommandQueue, Drawable RenderPassDescriptor, Vertex & Fragment functions, RenderPipelineDescriptor and RenderPipelineState.)")
    }
    
    
    
    func render(barData: [Int], barDataCompare: [Int]?) {
        
        //let barData = [93, 98, 95, 98, 95, 100, 87]
        var plot: [ShapeTri] = []
        
        
        for MOTScoreIndex in 0..<barData.count {
            //An indeterminate spacer, set to zero to fill the whole viewport
            let spacer = 0.03
        
            //The width of a bar point
            //Multiply by two, as we span from -1->0 then 0->1
            //In normalized space
            //Then recaluclated based on the viewport's size
            var widthNorm = (1.0 / Double(barData.count)) * 2 - spacer
            var width = widthNorm * Double(viewportSize.x)
            
            //We need to fit 2x more bars on the graph when in compare mode
            if(barDataCompare != nil) {
                widthNorm = (1.0 / Double(barData.count)) * 2 - spacer
                widthNorm = widthNorm / 2.0 //So we divide the size by 2
                width = widthNorm * Double(viewportSize.x)
            }
            
        
            //When compare exists, the size of the graph changes, and so should the spacing
            var spaceWidthNorm = Double(0)
            if(barDataCompare != nil) {
                //we need an extra space width of 1 bar graph's width
                //Because now we are adding 2 graphs in 1 MOTScoreIndex iteration
                //We also add a slight amout of space between the compare graphs
                spaceWidthNorm = widthNorm + 0.01
            }

            //X based on barData parameter
            //Start at the left hand side of the viewport, and make a x point every iteration until at 1/1 * 2 + width
            //Diveide SpaceWidthNorm by 2, as coordinates are centered in Metal
            var xNorm = -1.0 + (Double(MOTScoreIndex) / Double(barData.count + 0)) * (2.0)
            var x = xNorm * Double(viewportSize.x)
            
            //X-compare
            var xNormCompare: Double?
            var xCompare: Double?
            if( barDataCompare != nil) {
                //+1 becomes +0, as it is carried over
                xNormCompare = -1.0 + (Double(MOTScoreIndex) / Double(barDataCompare!.count)) * (2.0) + (spaceWidthNorm)
                xCompare = xNormCompare! * Double(viewportSize.x)
                
                xNorm = -1.0 + (Double(MOTScoreIndex) / Double(barData.count + 0)) * (2.0)
                x = xNorm * Double(viewportSize.x)
                
            }
            
            
            
            //Y based on barData Parameter
            let yNorm = Double(barData[MOTScoreIndex]) / 100 * 2
            let y = yNorm * Double(viewportSize.y)
            
            var yNormCompare: Double?
            var yCompare: Double?
            if (barDataCompare != nil) {
                yNormCompare = Double(barDataCompare![MOTScoreIndex]) / 100 * 2
                yCompare = yNormCompare! * Double(viewportSize.y)
            }
            
            
            
            print("x: \(Float(x))")
            print("y: \(Float(viewportSize.y))")
            print("width: \(Float(width))")
            // Create a unique color for each index of barData
            let color: vector_float4
            
            switch MOTScoreIndex {
            case 0:
                color = vector_float4(21 / 255,126 / 255,251 / 255,1.0)
            case 1:
                color = vector_float4(60 / 255,197 / 255,251 / 94,1.0)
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
            
            plot.append(ShapeTri(position: vector_float3(Float(x),-Float(viewportSize.y),1.0), color: color))
            plot.append(ShapeTri(position: vector_float3(Float(x + width),-Float(viewportSize.y),1.0), color: color))
            plot.append(ShapeTri(position: vector_float3(Float(x + width),-Float(viewportSize.y) + Float(y),1.0), color: color))
            
            plot.append(ShapeTri(position: vector_float3(Float(x + width),-Float(viewportSize.y) + Float(y),1.0), color: color))
            
            plot.append(ShapeTri(position: vector_float3(Float(x),-Float(viewportSize.y) + Float(y),1.0), color: color))
            plot.append(ShapeTri(position: vector_float3(Float(x),-Float(viewportSize.y),1.0), color: color))
            
            
            if(barDataCompare != nil) {
                
                plot.append(ShapeTri(position: vector_float3(Float(xCompare!),-Float(viewportSize.y),0), color: colorCompareShade))
                plot.append(ShapeTri(position: vector_float3(Float(xCompare! + width),-Float(viewportSize.y),0), color: colorCompareShade))
                plot.append(ShapeTri(position: vector_float3(Float(xCompare! + width),-Float(viewportSize.y) + Float(yCompare!),0), color: color)) //Top right
                
                plot.append(ShapeTri(position: vector_float3(Float(xCompare! + width),-Float(viewportSize.y) + Float(yCompare!),0), color: color)) //Top right
                plot.append(ShapeTri(position: vector_float3(Float(xCompare!),-Float(viewportSize.y) + Float(yCompare!),0), color: colorCompare))
                plot.append(ShapeTri(position: vector_float3(Float(xCompare!),-Float(viewportSize.y),0), color: colorCompareShade))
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
        let renderEncoder = commandBuffer?.makeRenderCommandEncoder(descriptor: drawableRenderDescriptor)!
        
        renderEncoder?.setRenderPipelineState(renderPipelineState)
        
        //ViewPort size must be set before the quad and triangle
        renderEncoder?.setVertexBytes(&viewportSize, length: MemoryLayout<vector_int2>.size, index: 1)
        
//        renderEncoder?.setVertexBytes(quad, length: MemoryLayout<Shape>.size * 6, index: 0)
//        renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 6)
//
//        renderEncoder?.setVertexBytes(triangle, length: MemoryLayout<Shape>.size * 3, index: 0)
//        renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 3)
//
        renderEncoder?.setVertexBytes(plot, length: MemoryLayout<ShapeTri>.size * plot.count, index: 0)
        renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: plot.count)
        
        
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
