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
        
        WebView().environmentObject(StatisticsReportComposer())
          
    }
}

struct StatisticsReportContentView_Previews: PreviewProvider {
    static var previews: some View {
        StatisticsReportContentView()
    }
}


struct WebView: UIViewRepresentable {
  
    @EnvironmentObject var statisticsComposeVM: StatisticsReportComposer
    
    func makeUIView(context: Context) -> WKWebView {
       return WKWebView()
        
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {

            guard let filePath_generate = statisticsComposeVM.renderInVoice(model: statisticsComposeVM.statisticsVM) else { return }
            DispatchQueue.main.async {
                uiView.loadHTMLString(filePath_generate, baseURL: URL(fileURLWithPath: Bundle.main.bundlePath))
                
            }
           
        }
    }

