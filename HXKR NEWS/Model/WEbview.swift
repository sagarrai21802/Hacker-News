//
//  WEbview.swift
//  HXKR NEWS
//
//  Created by Sagar Rai on 29/07/2025.
//

import Foundation
import WebKit
import SwiftUI

struct WebView : UIViewRepresentable {
    let urlstring : String?

    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }
    
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        if let safestring = urlstring {
            if let url = URL(string: safestring){
                let urlrequest = URLRequest(url: url)
                uiView.load(urlrequest)
            }
        }
    }
}
