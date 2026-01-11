//
//  ContentView.swift
//  LoopsINSwiftUI
//
//  Created by Atul on 20/12/25.
//

import SwiftUI

struct ContentView: View {
    
    var fruits = ["Apple","Banana","Strawberry","Mango","Oranges"]
    
    var body: some View {
//        VStack {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
//            Text("Hello, world!")
//        }
//        .padding()
        ForEach(fruits,id: \.self){ fruit in
            Text(fruit)
                .font(Font.largeTitle)
                .bold(true)
        }
    }
}

#Preview {
    ContentView()
}
