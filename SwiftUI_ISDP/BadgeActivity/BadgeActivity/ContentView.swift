//
//  ContentView.swift
//  BadgeActivity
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
            ZStack {
                Circle()
                    .fill(LinearGradient(
                        gradient: Gradient(colors: [.blue, .purple]),
                               startPoint: .top,
                               endPoint: .bottom
                           ))
                    .shadow(color: .black, radius: 5)
                    .frame(width: 200)
                    .overlay(Circle().stroke(Color.blue, lineWidth: 5))
                
                VStack{
                    Text("30")
                        .font(Font.system(size: 50, weight: .bold))
                        .foregroundStyle(.white)
                    Text("min")
                        .font(Font.system(size: 15, weight: .bold))
                        .foregroundStyle(.white)
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
