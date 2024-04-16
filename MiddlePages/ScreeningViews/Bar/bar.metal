//
//  metalLib.metal
//  resizableMetalSwiftUI
//
//  Created by Ben Fute on 1/17/24.
//

#include <metal_stdlib>
using namespace metal;


struct RasterizerData
{
    float4 position [[position]];
    float4 color;
};

typedef struct
{
    vector_float3 position;
    vector_float4 color; //0-1 rgbA
}shape;

vertex
RasterizerData vertexFunction(uint vertexID [[vertex_id]],
                              const device shape *shapeIn [[buffer(0)]], //Shape is passed in screen coordinates: e.g (0, 1000, 0);
                              constant vector_int2 &viewportSize [[buffer(1)]])
{
    RasterizerData out;
    out.position = vector_float4(0.0, 0.0, 0.0, 1.0); //Initialize the output position
    float3 pixelPosition = float3(shapeIn[vertexID].position.xyz); //initialize the input position to a float3 vector (float->float)
    const vector_float2 viewport = vector_float2(viewportSize); //initialize a viewport based on the size passed into the function
    vector_float3 normPosition = vector_float3(0.0, 0.0, 0.0); //initialize a normalized position vector
    
    //Calculation
    normPosition.xy = pixelPosition.xy / viewport.xy; //y: 1000 -> 0-1 value
    normPosition.z = pixelPosition.z;
    
    out.position.xyz = normPosition.xyz; //pass the 0-1 vale to the output
    out.color = shapeIn[vertexID].color;
    
    return out;
}

fragment //(shader)
float4 fragmentFunction(RasterizerData in [[stage_in]]){ //[[stage_in]] is used to declare an input variable that represetns the data interpolated from the output of the vertex fn
    
    //The interpolated data is produced by the rasterization process, which takes data from the vertex function and interpolates it across the fragments (pixels).
    return in.color;
}


struct Vertex {
    float4 position [[position]];
    float2 texCoord;
};

vertex Vertex vertex_main(device Vertex *vertices [[buffer(0)]],
                          uint vertexID [[vertex_id]])
{
    Vertex out;
    out.position = vertices[vertexID].position;
    out.texCoord = vertices[vertexID].texCoord;
    return out;
}

fragment float4 fragment_main(Vertex in [[stage_in]],
                              texture2d<float> tex [[texture(0)]])
{
    //You can make a sampler in the program source instead of in the API:
    constexpr sampler textureSampler (mag_filter::linear, min_filter::linear);
    float4 color = tex.sample(textureSampler, in.texCoord);
    return color;
}
