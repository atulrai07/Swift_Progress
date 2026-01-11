//
//  ContentView.swift
//  Memories
//
//  Created by Atul on 12/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading) {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
//            Text("Hello, world!")
            ZStack(alignment: .topTrailing){
                Image("Scenary1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 400)
                    .cornerRadius(15)
                Image(systemName: "heart.fill")
                    .foregroundStyle(Color.pink)
                    .padding()
                    .background(.gray.opacity(0.8))
                    .clipShape(Circle())
                    .offset(x:-10,y:10)
            }
            VStack(){
                HStack{
                    Text("Mount Andes")
                        .font(Font.largeTitle)
                    Label("13 Dec 2025", systemImage: "calendar")
                }
                Text("The Andes Mountains, often referred to as the \"Seven Sisters\", are a mountain range in southern South America.")
            }
            .padding()
            
        }
        .padding()
        .background(Color.gray.opacity(0.5))
        .clipShape(.rect(cornerRadius: 30))
        
    }
}

#Preview {
    ContentView()
}
