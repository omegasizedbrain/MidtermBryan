//
//  ContentView.swift
//  MidtermBryan
//
//  Created by Bryan Williams on 2025-10-17.
//  Student ID: 991706032
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            OrderView()
                .tabItem(){
                    Text("Order View")
                }
            AboutMeView()
                .tabItem(){
                    Text("About Me View")
                }
        }
    }
}

#Preview {
    ContentView()
}
