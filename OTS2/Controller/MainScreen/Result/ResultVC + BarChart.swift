//
//  ResultVC + BarChart.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import Charts

extension ResultViewController {
    
     func setupBarChartView() {
        
        // Add data to the chart
        let score = scoring()
        
        let labels = score.map { $0.categoryName }
        let values = score.map { $0.score }
        
        scrollView.barChartView.animate(yAxisDuration: 2.0)
        scrollView.barChartView.noDataText = "You need to provide data for the chart."
        
        var dataEntries: [BarChartDataEntry] = []
        
        for i in 0..<labels.count {
            
            let dataEntry = BarChartDataEntry(x: Double(i), y: values[i])
            dataEntries.append(dataEntry)
        }
        
        // zoom
        scrollView.barChartView.pinchZoomEnabled = false
        scrollView.barChartView.doubleTapToZoomEnabled = false
        scrollView.barChartView.scaleXEnabled = false
        scrollView.barChartView.scaleYEnabled = false
        
        scrollView.barChartView.extraRightOffset = 30
        scrollView.barChartView.extraBottomOffset = 20
        scrollView.barChartView.drawGridBackgroundEnabled = false
        scrollView.barChartView.chartDescription?.text = ""
        
        scrollView.barChartView.legend.enabled = false
        
        // drag
        scrollView.barChartView.dragEnabled = false
        
        let leftAxis = scrollView.barChartView.leftAxis
        leftAxis.axisMaximum = 100
        leftAxis.axisMinimum = 0

        
        let xAxis = scrollView.barChartView.xAxis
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
        scrollView.barChartView.data = chartData


    }
    
    
}
