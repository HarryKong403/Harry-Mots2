//
//  render.swift
//  texture
//
//  Created by Ben Fute on 1/11/24.
//

import Foundation
import MetalKit
import UIKit

struct OutData {
    var position: vector_float4
    var color: vector_float4
}

struct SamplerQuad {
    var inPosition: vector_float2
    var samplerPosition: vector_float2
}

class render: NSObject{
    var view: UIView
    var mtkView: MTKView
    var device: MTLDevice
    var library: MTLLibrary
    var renderWidth: Int
    var renderHeight: Int
    
    override init() {
        view = UIView()
        mtkView = MTKView()
        device = MTLCreateSystemDefaultDevice()!
        library = device.makeDefaultLibrary()!
        renderWidth = Int(UIScreen.main.bounds.width - 50 - 160)
        renderHeight = Int(UIScreen.main.bounds.width - 50 - 160)
        view.frame.size = CGSize(width: renderWidth, height: renderHeight)
        mtkView.frame = view.frame
        view.addSubview(mtkView)
    }
    
    init(withView controllerView: UIView){
        view = controllerView
        mtkView = MTKView()
        device = MTLCreateSystemDefaultDevice()!
        library = device.makeDefaultLibrary()!
        renderWidth = Int(UIScreen.main.bounds.width - 50 - 160)
        renderHeight = Int(UIScreen.main.bounds.width - 50 - 160)
        view.frame.size = CGSize(width: renderWidth, height: renderHeight)
        mtkView.frame = view.frame
        view.addSubview(mtkView)
    }
    
    func render() {
        let barData = [93, 98, 95, 98, 95, 100, 87]

        

        var plot: [OutData] = []
        
        for MOTScoreIndex in 0..<barData.count {
            let width = (1.0 / Double(barData.count + 1)) * 2 - 0.03
            let spaceWidth = (1.0 / Double(barData.count + 1)) * 2

            //One bar worth of spacing on either side
            let x = -1.0 + (Double(MOTScoreIndex) / Double(barData.count + 1)) * (2.0) + (spaceWidth / 2)
            
            let y = Double(barData[MOTScoreIndex]) / 100 * 2
                        
            // Create a unique color for each index of barData
            let color: vector_float4
            
            switch MOTScoreIndex {
            case 0:
                color = vector_float4(21 / 255,126 / 255,251 / 255,1)
            case 1:
                color = vector_float4(60 / 255,197 / 255,251 / 94,1)
            case 2:
                color = vector_float4(253 / 255,149 / 255,38 / 255,1)
            case 3:
                color = vector_float4(174 / 255,88 / 255,218 / 255,1)
            case 4:
                color = vector_float4(251 / 255,60 / 255,56 / 255,1)
            case 5:
                color = vector_float4(56 / 255,175 / 255,197 / 255,1)
            case 6:
                color = vector_float4(254 / 255,203 / 255,47 / 255,1)
            default:
                color = vector_float4(1,1,1,1)

                
            }
                                        
            
            plot.append(OutData(position: vector_float4(Float(x),-1,0,0), color: color))
            plot.append(OutData(position: vector_float4(Float(x + width),-1,0,0), color: color))
            plot.append(OutData(position: vector_float4(Float(x + width),-1 + Float(y),0,0), color: color))
            
            plot.append(OutData(position: vector_float4(Float(x + width),-1 + Float(y),0,0), color: color))
            
            plot.append(OutData(position: vector_float4(Float(x),-1 + Float(y),0,0), color: color))
            plot.append(OutData(position: vector_float4(Float(x),-1,0,0), color: color))
        }
        
        
        let textureVertexFn = library.makeFunction(name: "textureVertexShader")!
        let textureFragmentFn = library.makeFunction(name: "textureFragmentShader")!
        
        let textureDescriptor = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .bgra8Unorm, width: renderWidth, height: renderHeight, mipmapped: false)
        textureDescriptor.usage = [.renderTarget, .shaderRead]
        let texture = device.makeTexture(descriptor: textureDescriptor)!
        
        let textureRenderPassDescriptor = MTLRenderPassDescriptor()
        textureRenderPassDescriptor.colorAttachments[0].texture = texture
        textureRenderPassDescriptor.colorAttachments[0].loadAction = .clear
        textureRenderPassDescriptor.colorAttachments[0].clearColor = MTLClearColorMake(0.9, 0.9, 0.9, 1)
        textureRenderPassDescriptor.colorAttachments[0].storeAction = .store
        
        let textureRenderPipelineDescriptor = MTLRenderPipelineDescriptor()
        textureRenderPipelineDescriptor.vertexFunction = textureVertexFn
        textureRenderPipelineDescriptor.fragmentFunction = textureFragmentFn
        textureRenderPipelineDescriptor.sampleCount = 1
        textureRenderPipelineDescriptor.colorAttachments[0].pixelFormat = textureDescriptor.pixelFormat
        
        let renderPipelineState = try! device.makeRenderPipelineState(descriptor: textureRenderPipelineDescriptor)
        
        let commandQueue = device.makeCommandQueue()!
        let commandBuffer = commandQueue.makeCommandBuffer()!
        let renderEncoder: MTLRenderCommandEncoder = commandBuffer.makeRenderCommandEncoder(descriptor: textureRenderPassDescriptor)!
        
        renderEncoder.setVertexBytes(plot, length: MemoryLayout<OutData>.stride * plot.count, index: 0)
        renderEncoder.setRenderPipelineState(renderPipelineState)
        renderEncoder.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: plot.count)
        renderEncoder.endEncoding()
        
        // Next render pass
        let quad: [SamplerQuad] = [
            SamplerQuad(inPosition: vector_float2(1, -1), samplerPosition: vector_float2(1, 1)),
            SamplerQuad(inPosition: vector_float2(-1, -1), samplerPosition: vector_float2(0, 1)),
            SamplerQuad(inPosition: vector_float2(-1, 1), samplerPosition: vector_float2(0, 0)),
            SamplerQuad(inPosition: vector_float2(1, -1), samplerPosition: vector_float2(1, 1)),
            SamplerQuad(inPosition: vector_float2(-1, 1), samplerPosition: vector_float2(0, 0)),
            SamplerQuad(inPosition: vector_float2(1, 1), samplerPosition: vector_float2(1, 0))
        ]
        
        let drawingVertexFunction = library.makeFunction(name: "drawableVertexShader")!
        let drawingFragmentFunction = library.makeFunction(name: "drawableFragmentShader")!
        
        mtkView.device = device
        mtkView.colorPixelFormat = texture.pixelFormat
        mtkView.clearColor = MTLClearColorMake(0.9, 0.9, 0.9, 1)
        let drawableRenderPassDescriptor = mtkView.currentRenderPassDescriptor!
        
        let drawablePipelineDescriptor = MTLRenderPipelineDescriptor()
        drawablePipelineDescriptor.vertexFunction = drawingVertexFunction
        drawablePipelineDescriptor.fragmentFunction = drawingFragmentFunction
        drawablePipelineDescriptor.sampleCount = mtkView.sampleCount
        drawablePipelineDescriptor.colorAttachments[0].pixelFormat = texture.pixelFormat
        
        let drawableRenderPipelineState = try! device.makeRenderPipelineState(descriptor: drawablePipelineDescriptor)
        
        let drawableEncoder: MTLRenderCommandEncoder = commandBuffer.makeRenderCommandEncoder(descriptor: drawableRenderPassDescriptor)!
        
        drawableEncoder.setRenderPipelineState(drawableRenderPipelineState)
        drawableEncoder.setVertexBytes(quad, length: MemoryLayout<SamplerQuad>.stride * quad.count, index: 0)
        drawableEncoder.setFragmentTexture(texture, index: 0)
        drawableEncoder.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 6)
        drawableEncoder.endEncoding()
        
        commandBuffer.present(mtkView.currentDrawable!)
        commandBuffer.commit()
        
        
        
    }
    
    func renderCompare() {
        let barData = [93, 98, 95, 98, 95, 100, 87]
        let barDataCompare = [85, 75, 92, 95, 84, 84, 81]

        

        var plot: [OutData] = []
        
        for MOTScoreIndex in 0..<barData.count {
            let width = (1.0 / Double(barData.count * 2 + 1)) * 2 - 0.03
            let spaceWidth = (1.0 / Double(barData.count * 2 + 1)) * 2

            //One bar worth of spacing on either side
            let x = -1.0 + (Double(MOTScoreIndex) / Double(barData.count + 1)) * (2.0) + (spaceWidth / 1)
            let xCompare = -1.0 + (Double(MOTScoreIndex) / Double(barData.count + 1)) * (2.0) + (spaceWidth / 1) + width + 0.01

            let y = Double(barData[MOTScoreIndex]) / 100 * 2
            let yCompare = Double(barDataCompare[MOTScoreIndex]) / 100 * 2
            
            // Create a unique color for each index of barData
            let color: vector_float4
            
            switch MOTScoreIndex {
            case 0:
                color = vector_float4(21 / 255,126 / 255,251 / 255,1)
            case 1:
                color = vector_float4(60 / 255,197 / 255,251 / 94,1)
            case 2:
                color = vector_float4(253 / 255,149 / 255,38 / 255,1)
            case 3:
                color = vector_float4(174 / 255,88 / 255,218 / 255,1)
            case 4:
                color = vector_float4(251 / 255,60 / 255,56 / 255,1)
            case 5:
                color = vector_float4(56 / 255,175 / 255,197 / 255,1)
            case 6:
                color = vector_float4(254 / 255,203 / 255,47 / 255,1)
            default:
                color = vector_float4(1,1,1,1)

            }
            
            let colorCompare: vector_float4 = vector_float4(0,0,0,1)

                                        
            
            plot.append(OutData(position: vector_float4(Float(x),-1,0,0), color: color))
            plot.append(OutData(position: vector_float4(Float(x + width),-1,0,0), color: color))
            plot.append(OutData(position: vector_float4(Float(x + width),-1 + Float(y),0,0), color: color))
            
            plot.append(OutData(position: vector_float4(Float(x + width),-1 + Float(y),0,0), color: color))
            plot.append(OutData(position: vector_float4(Float(x),-1 + Float(y),0,0), color: color))
            plot.append(OutData(position: vector_float4(Float(x),-1,0,0), color: color))
            
            plot.append(OutData(position: vector_float4(Float(xCompare),-1,0,0), color: colorCompare))
            plot.append(OutData(position: vector_float4(Float(xCompare + width),-1,0,0), color: colorCompare))
            plot.append(OutData(position: vector_float4(Float(xCompare + width),-1 + Float(yCompare),0,0), color: colorCompare))
            
            plot.append(OutData(position: vector_float4(Float(xCompare + width),-1 + Float(yCompare),0,0), color: colorCompare))
            plot.append(OutData(position: vector_float4(Float(xCompare),-1 + Float(yCompare),0,0), color: colorCompare))
            plot.append(OutData(position: vector_float4(Float(xCompare),-1,0,0), color: colorCompare))
            
        }
        
        
        let textureVertexFn = library.makeFunction(name: "textureVertexShader")!
        let textureFragmentFn = library.makeFunction(name: "textureFragmentShader")!
        
        let textureDescriptor = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .bgra8Unorm, width: renderWidth, height: renderHeight, mipmapped: false)
        textureDescriptor.usage = [.renderTarget, .shaderRead]
        let texture = device.makeTexture(descriptor: textureDescriptor)!
        
        let textureRenderPassDescriptor = MTLRenderPassDescriptor()
        textureRenderPassDescriptor.colorAttachments[0].texture = texture
        textureRenderPassDescriptor.colorAttachments[0].loadAction = .clear
        textureRenderPassDescriptor.colorAttachments[0].clearColor = MTLClearColorMake(0.9, 0.9, 0.9, 1)
        textureRenderPassDescriptor.colorAttachments[0].storeAction = .store
        
        let textureRenderPipelineDescriptor = MTLRenderPipelineDescriptor()
        textureRenderPipelineDescriptor.vertexFunction = textureVertexFn
        textureRenderPipelineDescriptor.fragmentFunction = textureFragmentFn
        textureRenderPipelineDescriptor.sampleCount = 1
        textureRenderPipelineDescriptor.colorAttachments[0].pixelFormat = textureDescriptor.pixelFormat
        
        let renderPipelineState = try! device.makeRenderPipelineState(descriptor: textureRenderPipelineDescriptor)
        
        let commandQueue = device.makeCommandQueue()!
        let commandBuffer = commandQueue.makeCommandBuffer()!
        let renderEncoder: MTLRenderCommandEncoder = commandBuffer.makeRenderCommandEncoder(descriptor: textureRenderPassDescriptor)!
        
        renderEncoder.setVertexBytes(plot, length: MemoryLayout<OutData>.stride * plot.count, index: 0)
        renderEncoder.setRenderPipelineState(renderPipelineState)
        renderEncoder.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: plot.count)
        renderEncoder.endEncoding()
        
        // Next render pass
        let quad: [SamplerQuad] = [
            SamplerQuad(inPosition: vector_float2(1, -1), samplerPosition: vector_float2(1, 1)),
            SamplerQuad(inPosition: vector_float2(-1, -1), samplerPosition: vector_float2(0, 1)),
            SamplerQuad(inPosition: vector_float2(-1, 1), samplerPosition: vector_float2(0, 0)),
            SamplerQuad(inPosition: vector_float2(1, -1), samplerPosition: vector_float2(1, 1)),
            SamplerQuad(inPosition: vector_float2(-1, 1), samplerPosition: vector_float2(0, 0)),
            SamplerQuad(inPosition: vector_float2(1, 1), samplerPosition: vector_float2(1, 0))
        ]
        
        let drawingVertexFunction = library.makeFunction(name: "drawableVertexShader")!
        let drawingFragmentFunction = library.makeFunction(name: "drawableFragmentShader")!
        
        mtkView.device = device
        mtkView.colorPixelFormat = texture.pixelFormat
        mtkView.clearColor = MTLClearColorMake(0.9, 0.9, 0.9, 1)
        let drawableRenderPassDescriptor = mtkView.currentRenderPassDescriptor!
        
        let drawablePipelineDescriptor = MTLRenderPipelineDescriptor()
        drawablePipelineDescriptor.vertexFunction = drawingVertexFunction
        drawablePipelineDescriptor.fragmentFunction = drawingFragmentFunction
        drawablePipelineDescriptor.sampleCount = mtkView.sampleCount
        drawablePipelineDescriptor.colorAttachments[0].pixelFormat = texture.pixelFormat
        
        let drawableRenderPipelineState = try! device.makeRenderPipelineState(descriptor: drawablePipelineDescriptor)
        
        let drawableEncoder: MTLRenderCommandEncoder = commandBuffer.makeRenderCommandEncoder(descriptor: drawableRenderPassDescriptor)!
        
        drawableEncoder.setRenderPipelineState(drawableRenderPipelineState)
        drawableEncoder.setVertexBytes(quad, length: MemoryLayout<SamplerQuad>.stride * quad.count, index: 0)
        drawableEncoder.setFragmentTexture(texture, index: 0)
        drawableEncoder.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 6)
        drawableEncoder.endEncoding()
        
        commandBuffer.present(mtkView.currentDrawable!)
        commandBuffer.commit()
        
        
        
    }
    
}
