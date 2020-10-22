//
//  ResultVC + RadarChart.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import Charts


extension ResultScrollView {
    
    func setupRadarChartView() {
       
       // Add data to the chart
       let score = scoring()
       
       let labels = score.map { $0.categoryName }
       let values = score.map { $0.score }
       
       var entries = [RadarChartDataEntry]()
       for x in 0..<labels.count {
           entries.append(RadarChartDataEntry(value: values[x], data: values[x]))
       }
   
       
       let chartDataSet = RadarChartDataSet(entries: entries, label: "")
       
       let color = ChartColorTemplates.vordiplom()[2]
       chartDataSet.setColor(color)
       chartDataSet.fillColor = color
       chartDataSet.drawFilledEnabled = true
       chartDataSet.lineWidth = 2.0
       
        radarChartView.chartDescription?.text = ""
        radarChartView.legend.enabled = false
        radarChartView.rotationEnabled = false
        radarChartView.dragDecelerationEnabled = false
        radarChartView.extraRightOffset = 30
        radarChartView.extraLeftOffset = 30
       
        let xAxis = radarChartView.xAxis
       xAxis.labelPosition = .top
       xAxis.drawLabelsEnabled = true
       xAxis.labelCount = labels.count
       xAxis.valueFormatter = RadarAxisFormatDelegate()

        let yAxis = radarChartView.yAxis
       yAxis.axisMaximum = 100
       yAxis.axisMinimum = 0
       yAxis.drawLabelsEnabled = false
       let passPercentage = Double(PassPercentageValue().value)
       let ll = ChartLimitLine(limit: passPercentage, label: "")
       yAxis.addLimitLine(ll)
       
       
       chartDataSet.colors = ChartColorTemplates.joyful()
       chartDataSet.fillColor = UIColor.systemGreen
       chartDataSet.drawFilledEnabled = true
       chartDataSet.lineWidth = 2.0
       
       let data = RadarChartData(dataSet: chartDataSet)
       radarChartView.data = data
      
   }
   
    
}
