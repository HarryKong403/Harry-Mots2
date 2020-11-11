//
//  StatisticsReportComposer+NV3D.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/21/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation

import Foundation

extension StatisticsReportComposer {

    func NV3DGraphCountAndPercentage(name: String, div_name: String, labels: [String], series: [String]) -> String {

        var html = "<div id=\"\(div_name)\">\n"
        html += "<svg style=\"width:100%;height:\(labels.count * 20 + 100)px;\"></svg>\n"
        html += "</div>\n"
        html += "<script>\n"
        html += json(name: name, div_name: div_name, labels: labels, series: series)

        html += "var formatCount = d3.format(\",.0f\"),\n"
        html += "formatTime = d3.time.format(\"%H:%M\"),\n"
        html += "formatMinutes = function(d) { return formatTime(new Date(2012, 0, 1, 0, d)); };\n"

        html += "function show\(div_name)(){\n"
        html += "nv.addGraph(function() {\n"
        html += "var chart = nv.models.multiBarHorizontalChart()\n"
        html += ".x(function(d) { return d.label })\n"
        html += ".y(function(d) { return d.value })\n"
        html += ".margin({top: 30, right: 20, bottom: 50, left: 250})\n"
        html += ".showValues(true)\n"
        html += ".duration(350)\n"
        html += ".showControls(false);\n"

        html += "chart.valueFormat(formatMinutes);\n"

        html += "chart.yAxis\n"
        html += ".tickFormat(formatMinutes);\n"
        html += "d3.select('#\(div_name) svg')\n"
        html += ".datum(\(div_name))\n"
        html += ".call(chart);\n"
        html += "nv.utils.windowResize(chart.update);\n"

        html += "return chart;\n"
        html += "});\n"
        html += "}\n"
        html += "show\(div_name)();\n"
        html += "</script>\n"

        return html
    }



    func NV3DGraphTime(name: String, div_name: String, labels: [String], series: [String]) -> String {

        var html = "<div id=\"\(div_name)\">\n"
        html += "<svg style=\"width:100%;height:\(labels.count * 20 + 100)px;\"></svg>\n"
        html += "</div>\n"
        html += "<script>\n"
        html += json(name: name, div_name: div_name, labels: labels, series: series)

        html += "var formatCount = d3.format(\",.0f\"),\n"
        html += "formatTime = d3.time.format(\"%H:%M\"),\n"
        html += "formatMinutes = function(d) { return formatTime(new Date(2012, 0, 1, 0, d)); };\n"

        html += "function show\(div_name)(){\n"
        html += "nv.addGraph(function() {\n"
        html += "var chart = nv.models.multiBarHorizontalChart()\n"
        html += ".x(function(d) { return d.label })\n"
        html += ".y(function(d) { return d.value })\n"
        html += ".margin({top: 30, right: 20, bottom: 50, left: 250})\n"
        html += ".showValues(true)\n"
        html += ".duration(350)\n"
        html += ".showControls(false);\n"

        html += "chart.valueFormat(formatMinutes);\n"

        html += "chart.yAxis\n"
        html += ".tickFormat(formatMinutes);\n"
        html += "d3.select('#\(div_name) svg')\n"
        html += ".datum(\(div_name))\n"
        html += ".call(chart);\n"
        html += "nv.utils.windowResize(chart.update);\n"

        html += "return chart;\n"
        html += "});\n"
        html += "}\n"
        html += "show\(div_name)();\n"
        html += "</script>\n"

        return html
    }




    func NV3DGraph(name: String, div_name: String, labels: [String], series: [String], percentage: Bool) -> String {



        var html = "<div id=\"\(div_name)\">\n"
        html += "<svg style=\"width:100%;height:\(labels.count * 20 + 100)px;\"></svg>\n"
        html += "</div>\n"
        html += "<script>\n"
        html += json(name: name, div_name: div_name, labels: labels, series: series)

        html += "function show\(div_name)(){\n"
        html += "nv.addGraph(function() {\n"
        html += "var chart = nv.models.multiBarHorizontalChart()\n"
        html += ".x(function(d) { return d.label })\n"
        html += ".y(function(d) { return d.value })\n"
        html += ".margin({top: 30, right: 20, bottom: 50, left: 250})\n"
        html += ".showValues(true)\n"
        html += ".duration(350)\n"
        html += ".showControls(false);\n"

        //html += "chart.valueFormat(d3.format('\(format)'));\n" ORIGINAL
        if percentage == true{
            html += "chart.valueFormat(d3.format(\".0%\"));\n"
        }else{
            html += "chart.valueFormat(d3.format(\"d\"));\n"
        }

        html += "chart.yAxis\n"
        
        //html += ".tickFormat(d3.format('\(format)'));\n"
        if percentage == true{
            html += ".tickFormat(d3.format(\".0%\"));\n"
        }else{
            html += ".tickFormat(d3.format(\"d\"));\n"
        }
        
        
        html += "d3.select('#\(div_name) svg')\n"
        html += ".datum(\(div_name))\n"
        html += ".call(chart);\n"
        html += "nv.utils.windowResize(chart.update);\n"

        html += "return chart;\n"
        html += "});\n"
        html += "}\n"
        html += "show\(div_name)();\n"
        html += "</script>\n"

        print(html);
        return html
    }



    func NV3DGraphWithFloatingValue(name: String, div_name: String, labels: [String], series: [String]) -> String {

        let format = ".1f"

        var html = "<div id=\"\(div_name)\">\n"
        html += "<svg style=\"width:100%;height:\(labels.count * 20 + 100)px;\"></svg>\n"
        html += "</div>\n"
        html += "<script>\n"
        html += json(name: name, div_name: div_name, labels: labels, series: series)

        html += "function show\(div_name)(){\n"
        html += "nv.addGraph(function() {\n"
        html += "var chart = nv.models.multiBarHorizontalChart()\n"
        html += ".x(function(d) { return d.label })\n"
        html += ".y(function(d) { return d.value })\n"
        html += ".margin({top: 30, right: 20, bottom: 50, left: 250})\n"
        html += ".showValues(true)\n"
        html += ".duration(350)\n"
        html += ".showControls(false);\n"

        html += "chart.valueFormat(d3.format('\(format)'));\n"

        html += "chart.yAxis\n"
        html += ".tickFormat(d3.format('\(format)'));\n"
        html += "d3.select('#\(div_name) svg')\n"
        html += ".datum(\(div_name))\n"
        html += ".call(chart);\n"
        html += "nv.utils.windowResize(chart.update);\n"

        html += "return chart;\n"
        html += "});\n"
        html += "}\n"
        html += "show\(div_name)();\n"
        html += "</script>\n"
        
        return html
    }




    func json(name: String, div_name: String, labels: [String], series: [String]) -> String {
        let nv3d = json_data(labels: labels, series: series)

        var json = "var \(div_name) = [\n"
        json += "{\n"
        json += "\"key\": \"\(name)\",\n"
        json += "\"color\": \"#4f99b4\",\n"
        json += "\"values\": [\n"
        json += nv3d.joined(separator: ", ")
        json += "\n"
        json += "]\n"
        json += "}\n"
        json += "]\n"

        return json

    }

    func json_data(labels: [String], series: [String]) -> [String] {
        let count = min( labels.count, series.count )
        var json_data = [String]()

        for i in 0..<count {
            json_data.append("{\"label\" : \"\(labels[i])\" ,\"value\" : \(series[i])}")
        }

        return json_data
    }

}
