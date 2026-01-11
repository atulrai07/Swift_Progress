//
//  ContentView.swift
//  MiniHeader
//
//  Created by Atul on 11/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Color.blue
                .frame(height:150)
                .overlay(
                    Text("This is the header")
                        .position(x: 145, y: 30)
                        .font(Font.largeTitle.bold())
                        .foregroundStyle(Color.white)
                )
            Color.white
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
