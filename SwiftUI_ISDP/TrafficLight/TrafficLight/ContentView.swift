//
//  ContentView.swift
//  TrafficLight
//
//  Created by Atul on 11/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
//            Text("Hello, world!")
            ZStack{
                Rectangle()
                    .fill(.black)
                    .frame(width: 100, height: 275)
                    .cornerRadius(25)
                VStack{
                    Circle()
                        .fill(Color.red)
                        .frame(width: 75, height: 75)
                    Circle()
                        .fill(Color.yellow)
                        .frame(width: 75, height: 75)
                    Circle()
                        .fill(Color.green)
                        .frame(width: 75, height: 75)
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
