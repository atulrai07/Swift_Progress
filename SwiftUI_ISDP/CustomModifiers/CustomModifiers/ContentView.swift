//
//  ContentView.swift
//  CustomModifiers
//
//  Created by Atul on 12/12/25.
//

import SwiftUI

struct myTitle : ViewModifier{
    func body(content: Content) -> some View {
        content
            .foregroundStyle(.blue)
            .font(.largeTitle)
            .padding()
    }
}
extension View {
    func Title() -> some View {
        modifier(myTitle())
    }
}

struct waterMark : ViewModifier{
    var text : String
    func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottomTrailing){
                Text(text)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .background(.blue)
            }
    }
}

extension View {
    func WaterMark(with text : String) -> some View{
        modifier(waterMark(text: text))
    }
}

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
                .Title()
            Rectangle()
                .fill(.red)
                .frame(height: 300)
                .cornerRadius(25)
                .WaterMark(with: "Atul")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
