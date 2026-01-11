//
//  ContentView.swift
//  WeatherCard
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
                    .fill(Color.gray)
                    .frame(width: 400,height: 300)
                    .cornerRadius(25)
                VStack(alignment: .leading){
                    Image("Clouds")
                        .resizable()
                        .frame(width: 380,height: 200)
                        .cornerRadius(25)
                        .shadow(color: .black, radius: 10)
                    Text("Cloudy")
                        .font(Font.title)
                        .foregroundStyle(.white)
                    Text("21°C")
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
