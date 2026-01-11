//
//  ContentView.swift
//  ViewSizingTask
//
//  Created by SidMoon on 21/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading) {
            Rectangle()
                .fill(.gray.opacity(0.5))
                .frame(width: 200, height: 100)
                .cornerRadius(12)
                .overlay(Text("Hii...How are you?"))
        }
        .padding()
        .position(x:130, y:400)
        
        VStack{
            Rectangle()
                .fill(.green.opacity(0.5))
                .frame(width: 200, height: 100)
                .cornerRadius(12)
                .overlay(Text("All good...What about you?"))
        }
        .padding()
        .position(x:270, y:120)
    }
}

#Preview {
    ContentView()
}
