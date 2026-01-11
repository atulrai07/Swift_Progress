//
//  ContentView.swift
//  ViewModifier
//
//  Created by Atul on 11/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            //Text Modifiers
            Text("Welcome to Swift UI")
                .font(Font.title)
                .foregroundStyle(Color.purple)
                .fontWeight(.bold)
            Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Lorem ipsum dolor sit amet, consectetur adipiscing elit.")
                .multilineTextAlignment(.center)
                .lineSpacing(10)
                .fontWeight(.heavy)
            
            //Image Modifiers
            Image("Moon")
                .resizable()
                .scaledToFit()
                .frame(width: 160, height: 160)
                .clipShape(.circle)
                .overlay(
                    Circle().stroke(.blue, lineWidth: 4)
                )
            
            Color.blue
                .frame(height: 40)
                .clipShape(.capsule)
            
            
            Button("Click me"){
                
            }
            .padding()
            .background(Color.blue.opacity(0.8))
            .foregroundColor(.white)
            .cornerRadius(25)
            
            Label("Your Profile", systemImage: "person.fill")
        }
        VStack{
            Text("Title")
                .font(.title)
                .foregroundStyle(.blue)
                .background(.red)
            Text("Subtitle")
                .font(.subheadline)
        }
        .padding()
        .background(.orange)
        .clipShape(Rectangle())
        .cornerRadius(25)
        
    }
}

#Preview {
    ContentView()
}
