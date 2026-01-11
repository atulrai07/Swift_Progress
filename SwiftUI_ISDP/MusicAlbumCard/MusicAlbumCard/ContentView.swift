//
//  ContentView.swift
//  MusicAlbumCard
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
                    .frame(width: 390,height: 210)
                    .cornerRadius(25)
                VStack{
                    Image("Music")
                        .resizable()
                        .frame(width: 380,height: 200)
                        .cornerRadius(25)
                }
                
            }
            Text("Your Album Name")
                .font(Font.largeTitle)
                .fontWeight(.bold)
            Text("Your artist name")
                .font(Font.caption)
                .fontWeight(.bold)
                .foregroundStyle(.gray)
            Button("2025"){}
                .frame(width: 60)
                .padding(10)
                .font(Font.system(size: 15))
                .background(.blue)
                .foregroundStyle(.white)
                .cornerRadius(50)
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
