//
//  ContentView.swift
//  HXKR NEWS
//
//  Created by Sagar Rai on 27/07/2025.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var netwrokmanager = Networking()
    var body: some View {
        
        NavigationView {
            List(netwrokmanager.posts) {
                post in
                NavigationLink(destination: DetailView(urls: post.url)) {
                    HStack {
                        Text((String)(post.points))
                        Text(post.title)
                    }
                }
              
            }.navigationTitle("HXKR News")
            
        }.onAppear(){
            netwrokmanager.datafetching()
        }
        
        
    }
}

#Preview {
    ContentView()
}


