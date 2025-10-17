//
//  AboutMeView.swift
//  MidtermBryan
//
//  Created by Bryan Williams on 2025-10-17.
//  Student ID: 991706032
//

import SwiftUI

struct AboutMeView: View {
    var body: some View {
        VStack{
            Text("About Me:").font(.title)
            Spacer()
            Text("Name: Bryan Williams").font(.title3)
            Text("Student Number: 991706032").font(.title3)
            Spacer()
        }
    }
}

#Preview {
    AboutMeView()
}
