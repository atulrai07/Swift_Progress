//
//  ContentView.swift
//  InstagramProfileMock
//
//  Created by SidMoon on 21/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack {
            Image("image")
                .resizable()
                .frame(width: 80, height: 80)
                .clipShape(.circle)
                .overlay(Image(systemName: "plus.circle").foregroundStyle(.blue).background(.white).clipShape(.circle).position(x: 70, y: 67))
            VStack(alignment: .leading){
                Text("Travel")
                    .fontWeight(.bold)
                HStack{
                    VStack{
                        Text("4")
                            .font(.headline)
                        Text("Posts")
                    }
                    VStack{
                        Text("22")
                            .font(.headline)
                        Text("Followers")
                    }
                    VStack{
                        Text("1")
                            .font(.headline)
                        Text("Following")
                    }
                }
            }
        }
        .padding()
        .position(x:190, y:80)
    }
}

#Preview {
    ContentView()
}
