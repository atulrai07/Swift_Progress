//
//  ContentView.swift
//  LayoutFundamentals
//
//  Created by Atul on 12/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
            Text("Idli Sambher")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("Steamed RIce Cakes with lentils soup and a dollop of chutney 🤤")
            Text("")
            
            Text("Atul Rai")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("23SCSE1010659")
            Text("Good Boy")
            Image("myPhoto")
                .resizable()
                .frame(width: 200, height : 250)

        }
        .padding()
    }
}

#Preview {
    ContentView()
}
