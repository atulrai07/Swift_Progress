//
//  ContentView.swift
//  MoodOfTheDay
//
//  Created by Atul on 11/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Mood of the Day")
            
            ZStack{
                Circle()
                    .fill(Color.yellow)
                Image(systemName: "star.fill")
                    .font(.system(size: 200))
            }
            Text("Feeling Focused")
                .font(Font.largeTitle.bold())
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
