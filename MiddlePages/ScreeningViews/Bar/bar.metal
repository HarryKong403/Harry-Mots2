
//
//  bar.metal
//  configureReportWithTests
//
//  Created by Ben Fute on 1/12/24.
//

#include <metal_stdlib>
using namespace metal;
struct      inData{
    float4      position    [[position]];
    float4      color;
};

struct      textureSamplerData
{
    float4      position    [[position]];
    float2      textureCoordinate;
};

struct      passedData
{
    float2      position;
    float2      textureCoord;
};


vertex
inData      textureVertexShader(uint                    vertexID        [[vertex_id]],
                                constant    inData      *triangle       [[buffer(0)]])
{
    inData      outData;
    outData.position        =   float4(0,0,0,1);
    outData.position.xy     =   triangle[vertexID].position.xy;
    outData.color           =   triangle[vertexID].color;
    return      outData;
}

fragment
float4      textureFragmentShader(inData                outData        [[stage_in]])
{
    return      outData.color;
}

vertex
textureSamplerData      drawableVertexShader(const    uint                                 vertexID        [[vertex_id]],
                                             const    device   passedData     *quad         [[buffer(0)]])
{
    textureSamplerData          outData;
    outData.position            =   float4(0,0,0,1);
    outData.position.xy         =   quad[vertexID].position.xy;
    outData.textureCoordinate   =   quad[vertexID].textureCoord;
    return      outData;
}

fragment
float4                  drawableFragmentShader(textureSamplerData           outData     [[stage_in]],
                                               texture2d<float>             texture     [[texture(0)]])
{
    sampler     sam;
    float4      colorSample     =       texture.sample(sam,outData.textureCoordinate);
    return      colorSample;
}
