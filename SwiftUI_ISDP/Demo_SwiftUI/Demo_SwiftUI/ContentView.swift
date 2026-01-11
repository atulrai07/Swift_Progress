//
//  ContentView.swift
//  Demo_SwiftUI
//
//  Created by Atul on 09/12/25.
//

import SwiftUI

struct ContentView: View {
    @State public var title = "Choose a Ball"
    var body: some View {
        VStack {
            Image(systemName: "sun.max")
                .imageScale(.large)
                .foregroundStyle(Color.orange)
            Text("Hey User!")
                .foregroundStyle(.myPrimaryApp)
                .font(.headline)
            Text("Actually I am under the water")
                .font(.subheadline)
                .foregroundStyle(.mySecondaryApp)
            HStack{
                Image("CricketBallImage")
                    .resizable()
                    .frame(width: 50, height: 50)
                Image("SoccerBallImage")
                    .resizable()
                    .frame(width: 60, height: 60)
                Image("BasketBallImage")
                    .resizable()
                    .frame(width: 50, height: 50)
            }
            Text(title)
                .foregroundStyle(.myPrimaryApp)
            HStack{
                Button(action: {
                    title = "Starting the game..."
                }) {
                    Label("Cricket", systemImage: "ball.circle.fill")
                        .padding(10)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(28)
                }
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
