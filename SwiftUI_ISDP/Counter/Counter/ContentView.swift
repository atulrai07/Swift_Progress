//
//  ContentView.swift
//  Counter
//
//  Created by Atul on 10/12/25.
//

import SwiftUI

struct ContentView: View {
    @State var color: Color = .blue

    var body: some View {
        VStack {
            color
            Button("on/off") {
                if color == .blue {
                    color = .red
                } else {
                    color = .blue
                }
            }
            .padding()
        }
        .padding()
        .ignoresSafeArea()
    }
}

#Preview {
    ContentView()
}

