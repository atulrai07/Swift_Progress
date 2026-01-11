//
//  ContentView.swift
//  ModifierUserPuzzle
//
//  Created by Atul on 11/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            
            Text("Swift UI")
                .foregroundStyle(Color.white)
                .padding()
                .background(Color.red)
                .cornerRadius(20)
                .padding()
                .cornerRadius(20)//not working
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
