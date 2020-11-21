//
//  StatisticsReportContentView.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/20/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI
import WebKit

struct StatisticsReportContentView: View {
    
    var body: some View {
        
       WebView()
    }
}

struct StatisticsReportContentView_Previews: PreviewProvider {
    static var previews: some View {
        StatisticsReportContentView()
    }
}


struct WebView: UIViewRepresentable {
    
    func makeUIView(context: Context) -> WKWebView {
       return WKWebView()
        
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        do {
            
            guard let filePath = Bundle.main.path(forResource: "Statistics_Report", ofType: "html")
            else {
                // File Error
                print ("File reading error")
                return
                
            }
            
            let contents =  try String(contentsOfFile: filePath, encoding: .utf8)
            let baseUrl = URL(fileURLWithPath: filePath)
            uiView.loadHTMLString(contents as String, baseURL: baseUrl)
        }
        catch {
            print ("File HTML error")
        }
    }
}
