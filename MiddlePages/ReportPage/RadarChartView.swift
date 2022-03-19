//
//  RadarChartView.swift
//  ReportPage
//
//  Created by Luke Wangsness on 8/27/21.
//  Code adapted from https://betterprogramming.pub/data-visualization-with-swiftui-radar-charts-64124aa2ac0b
//  and https://www.youtube.com/watch?v=e3K9XxU3Pvk

import SwiftUI

func deg2rad(_ number: CGFloat) -> CGFloat {
    return number * .pi / 180
}

func radAngle_fromFraction(numerator:Int, denominator: Int) -> CGFloat {
    return deg2rad(360 * (CGFloat((numerator))/CGFloat(denominator)))
}

func degAngle_fromFraction(numerator:Int, denominator: Int) -> CGFloat {
    return 360 * (CGFloat((numerator))/CGFloat(denominator))
    
}

func getAngle(numerator: Int, denominator: Int) -> CGFloat {
    return CGFloat(numerator) * 2 * .pi / CGFloat(denominator) - .pi / 2
}

struct RadarChartView: View {
    var data: [Double]
    var labels: [String]
    var labelWidth:CGFloat = 100
    var width:CGFloat
    let gridColor: Color
    let dataColor: Color
    
    var body: some View {
        ZStack {
            RadarChartGrid(categories: data.count, divisions: 10)
                .stroke(gridColor, lineWidth: 0.5)
            RadarChartPath(data: data)
                .fill(dataColor.opacity(0.3))
            RadarChartPath(data: data)
                .stroke(dataColor, lineWidth: 2.0)
            
            //Labels
            ForEach(0..<self.labels.count){i in
                Text(self.labels[i])
                    .fixedSize(horizontal: false, vertical: true)
                    .font(.system(size: 12)) // TODO: dynamic size based on length of label
                    .frame(width:self.labelWidth, height:10)
                    .rotationEffect(.degrees(
                        (getAngle(numerator: i, denominator: self.labels.count) > .pi / 2 && getAngle(numerator: i, denominator: self.labels.count) < 3 * .pi / 2) ? 180 : 0
                        ))
                    .background(Color.clear)
                    .offset(x: self.width / 2 + 30)
                    .rotationEffect(.radians(
                        //Double(radAngle_fromFraction(numerator: i, denominator: self.labels.count)
                        Double(getAngle(numerator: i, denominator: self.labels.count))
                    ))
            }
        }
    }
}

struct RadarChartGrid: Shape {
    let categories: Int
    let divisions: Int

    func path(in rect: CGRect) -> Path {
        let radius = min(rect.maxX - rect.midX, rect.maxY - rect.midY)
        let stride = radius / CGFloat(divisions)
        var path = Path()

        for category in 1 ... categories {
            path.move(to: CGPoint(x: rect.midX, y: rect.midY))
            path.addLine(to: CGPoint(x: rect.midX + cos(CGFloat(category) * 2 * .pi / CGFloat(categories) - .pi / 2) * radius, y: rect.midY + sin(CGFloat(category) * 2 * .pi / CGFloat(categories) - .pi / 2) * radius))
        }

        for step in 1 ... divisions {
            let rad = CGFloat(step) * stride
            path.move(to: CGPoint(x: rect.midX + cos(-.pi / 2) * rad,
                                y: rect.midY + sin(-.pi / 2) * rad))

        for category in 1 ... categories {
            path.addLine(to: CGPoint(x: rect.midX + cos(CGFloat(category) * 2 * .pi / CGFloat(categories) - .pi / 2) * rad, y: rect.midY + sin(CGFloat(category) * 2 * .pi / CGFloat(categories) - .pi / 2) * rad))
            }
        }

        return path
    }
}

struct RadarChartPath: Shape {
    let data: [Double]

    func path(in rect: CGRect) -> Path {
        guard
            3 <= data.count,
            let minimum = data.min(),
            0 <= minimum,
            let maximum = data.max()
        else { return Path() }

        let radius = min(rect.maxX - rect.midX, rect.maxY - rect.midY)
        var path = Path()

        for (index, entry) in data.enumerated() {
            switch index {
                case 0:
                    path.move(to: CGPoint(x: rect.midX + CGFloat(entry / maximum) * cos(CGFloat(index) * 2 * .pi / CGFloat(data.count) - .pi / 2) * radius,
                                          y: rect.midY + CGFloat(entry / maximum) * sin(CGFloat(index) * 2 * .pi / CGFloat(data.count) - .pi / 2) * radius))

                default:
                    path.addLine(to: CGPoint(x: rect.midX + CGFloat(entry / maximum) * cos(CGFloat(index) * 2 * .pi / CGFloat(data.count) - .pi / 2) * radius,
                                             y: rect.midY + CGFloat(entry / maximum) * sin(CGFloat(index) * 2 * .pi / CGFloat(data.count) - .pi / 2) * radius))
                }
        }
        path.closeSubpath()
        
        return path
    }
}

//struct RadarChartView_Previews: PreviewProvider {
//    static var previews: some View {
//        RadarChartView()
//    }
//}
