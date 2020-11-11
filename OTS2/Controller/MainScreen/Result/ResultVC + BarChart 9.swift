//
//  ResultVC + BarChart.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import Charts

extension ResultScrollView {
    
     func setupBarChartView() {
        
        // Add data to the chart
        let score = scoring()
        
        let labels = score.map { $0.categoryName }
        let values = score.map { $0.score }
        
        barChartView.animate(yAxisDuration: 2.0)
        barChartView.noDataText = "You need to provide data for the chart."
        
        var dataEntries: [BarChartDataEntry] = []
        
        for i in 0..<labels.count {
            
            let dataEntry = BarChartDataEntry(x: Double(i), y: values[i])
            dataEntries.append(dataEntry)
        }
        
        // zoom
        barChartView.pinchZoomEnabled = false
        barChartView.doubleTapToZoomEnabled = false
        barChartView.scaleXEnabled = false
        barChartView.scaleYEnabled = false
        
        barChartView.extraRightOffset = 30
        barChartView.extraBottomOffset = 20
        barChartView.drawGridBackgroundEnabled = false
        barChartView.chartDescription?.text = ""
        
        barChartView.legend.enabled = false
        
        // drag
        barChartView.dragEnabled = false
        
        let leftAxis = barChartView.leftAxis
        leftAxis.axisMaximum = 100
        leftAxis.axisMinimum = 0

        
        let xAxis = barChartView.xAxis
        xAxis.labelPosition = .bottom
        xAxis.drawLabelsEnabled = true
        xAxis.labelCount = labels.count
        
        // TODO
        xAxis.valueFormatter = BarAxisFormatDelegate()
        
        let passPercentage = Double(PassPercentageValue().value)
        let ll = ChartLimitLine(limit: passPercentage, label: "")
        leftAxis.addLimitLine(ll)
        
        
        let chartDataSet = BarChartDataSet(entries: dataEntries, label: "")
        let chartData = BarChartData(dataSet: chartDataSet)
        barChartView.data = chartData


    }
    
    
}
