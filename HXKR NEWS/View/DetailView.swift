//
//  DetailView.swift
//  HXKR NEWS
//
//  Created by Sagar Rai on 29/07/2025.
//

import SwiftUI
import WebKit

struct DetailView: View {
    let urls : String?

    
    var body: some View {
       WebView(urlstring: urls)
    }
}

#Preview {
    DetailView(urls : "www.google.com")
}


