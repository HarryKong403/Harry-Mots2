//
//  BarChartView.swift
//  ReportPage
//
//  Created by Luke Wangsness on 8/30/21.
//  adapted from: https://towardsdatascience.com/data-visualization-with-swiftui-bar-charts-599de6c0d79c
//

import SwiftUI

struct BarChartView: View {
    var data: [Double]
    var labels: [String]
    let accentColor: Color
    let axisColor: Color
    let showGrid: Bool
    let gridColor: Color
    let spacing: CGFloat

//    private var minimum: Double { (data.min() ?? 0) * 0.95 }
//    private var maximum: Double { (data.max() ?? 1) * 1.05 }
    let minimum: Double = 0
    let maximum: Double = 10
    
    var body: some View {
        VStack {
            Text("Question Accuracy").font(.title3)
            ZStack {
                if showGrid {
                  BarChartGrid(divisions: 10)
                    .stroke(gridColor.opacity(0.2), lineWidth: 0.5)
                }

                BarStack(data: data,
                         labels: labels,
                         accentColor: accentColor,
                         gridColor: gridColor,
                         showGrid: showGrid,
                         min: minimum,
                         max: maximum,
                         spacing: spacing)

                BarChartAxes()
                  .stroke(Color.black, lineWidth: 2)
            }
            LabelStack(labels: labels, spacing: spacing)
        }
        .padding([.horizontal, .top], 20)
    }
}

struct BarChartGrid: Shape {
    let divisions: Int

    func path(in rect: CGRect) -> Path {
        var path = Path()
        let stepSize = rect.height / CGFloat(divisions)

        (1 ... divisions).forEach { step in
            path.move(to: CGPoint(x: rect.minX, y: rect.maxY - stepSize * CGFloat(step)))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - stepSize * CGFloat(step)))
        }

        return path
    }
}

struct BarChartAxes: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()

        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))

        return path
    }
}

struct BarStack: View {
    var data: [Double]
    var labels: [String]
    let accentColor: Color
    let gridColor: Color
    let showGrid: Bool
    let min: Double
    let max: Double
    let spacing: CGFloat

    var body: some View {
        HStack(alignment: .bottom, spacing: spacing) {
            ForEach(0 ..< data.count) { index in
                Bar(data: data[index], max: max, min: min, color: accentColor)
//                LinearGradient(
//                    gradient: .init(
//                        stops: [
//                            .init(color: Color.secondary.opacity(0.6), location: 0),
//                            .init(color: accentColor.opacity(0.6), location: 0.4),
//                            .init(color: accentColor, location: 1)
//                        ]),
//                    startPoint: .bottom,
//                    endPoint: .top
//                )
//                .clipShape(BarPath(data: data[index], max: max, min: min))
//                .overlay(Text("Test").offset(y: CGFloat((data - min) / (max - min)) * rect.height))
            }
        }
        //.shadow(color: .black, radius: 5, x: 1, y: 1)
        .padding(.horizontal, spacing)
    }
}

struct Bar: View {
    let data: Double
    let max: Double
    let min: Double
    let color: Color
    
    var body: some View {
        GeometryReader { geometry in
            RoundedRectangle(cornerRadius: 5)
                .strokeBorder(color, lineWidth: 2)
                //.fill(color.opacity(0.3))
                .background(backgroundBar)
                .overlay(Text("\(data * 10.0, specifier: "%.1f")%"))
                .frame(width: CGFloat(geometry.size.width), height: CGFloat((data - min) / (max - min)) * geometry.size.height)
                .offset(y: geometry.size.height - CGFloat((data - min) / (max - min)) * geometry.size.height)
        }
    }
    
    var backgroundBar: some View {
        RoundedRectangle(cornerRadius: 0.5).foregroundColor(color.opacity(0.3))
    }
}

struct BarPath: Shape {
    let data: Double
    let max: Double
    let min: Double

    func path(in rect: CGRect) -> Path {
        guard min != max else {
            return Path()
        }

        let height = CGFloat((data - min) / (max - min)) * rect.height
        let bar = CGRect(x: rect.minX, y: rect.maxY - (rect.minY + height), width: rect.width, height: height)

        return RoundedRectangle(cornerRadius: 5).path(in: bar)
            
  }
}

struct LabelStack: View {
    var labels: [String]
    let spacing: CGFloat

    var body: some View {
        HStack(alignment: .center, spacing: spacing) {
            ForEach(labels, id: \.self) { label in
                Text(label)
                    .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, spacing)
    }
}

//struct BarChartView_Previews: PreviewProvider {
//    static var previews: some View {
//        BarChartView()
//    }
//}
