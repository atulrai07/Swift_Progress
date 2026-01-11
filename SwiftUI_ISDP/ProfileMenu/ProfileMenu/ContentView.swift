//
//  ContentView.swift
//  ProfileMenu
//
//  Created by Atul on 12/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack{
            ZStack{
                Circle()
                    .frame(width: 260, height: 360)
                Image("userPhoto")
                    .resizable()
                    .frame(width: 250, height: 250)
                    .clipShape(Circle())
                Image(systemName: "graduationcap.circle")
                    .background(.black)
                    .clipShape(Circle())
                    .foregroundStyle(.yellow)
                    .font(.system(size: 50))
                    .offset(x:70,y: 100)
                Image(systemName: "star.circle.fill")
                    .background(.black)
                    .clipShape(Circle())
                    .foregroundStyle(.yellow)
                    .font(.system(size: 50))
                    .offset(x:0,y: 110)
                Image(systemName: "backpack.circle")
                    .background(.black)
                    .clipShape(Circle())
                    .foregroundStyle(.yellow)
                    .font(.system(size: 50))
                    .offset(x:-70,y: 100)
            }
            Text("Atul Rai")
                .font(.largeTitle)
                .bold(true)
                .padding(.top,-40)
                .foregroundStyle(.white)
            Text("23SCSE1010659")
                .foregroundStyle(.white)
            Text("Hi I am Atul Rai, I am a BTech 3rd Year student. I am currently pursuing my graduation in Software Engineering.")
                .padding(.leading,10).padding(.top,5).padding(.trailing,10)
                .foregroundStyle(.white)
            HStack(alignment: .top){
                Text("Expertise")
                    .font(.headline)
                    .bold(true)
                    .foregroundStyle(Color(.white))
                    .padding(10)
                Spacer()
                Rectangle()
                    .fill(Color(.yellow))
                    .clipShape(Capsule())
                    .frame(width: 80,height: 30)
                    .padding(5)
                    .overlay(
                        Text("iOS")
                    )
                Rectangle()
                    .fill(Color(.yellow))
                    .clipShape(Capsule())
                    .frame(width: 80,height: 30)
                    .padding(5)
                    .overlay(
                        Text("Android")
                    )
                Rectangle()
                    .fill(Color(.yellow))
                    .clipShape(Capsule())
                    .frame(width: 80,height: 30)
                    .padding(5)
                    .overlay(
                        Text("DSA")
                    )
            }
            Rectangle()
                .fill(Color(.yellow))
                .clipShape(Capsule())
                .frame(width: 120,height: 30)
                .padding(5)
                .overlay(
                    HStack{
                        Image(systemName: "phone.fill")
                        Text("Connect")
                    }
                )
                .padding()
        }
        .padding(.top,-20).padding(.bottom,10)
        .background(.black.opacity(0.9))
        .cornerRadius(20)
        
    }
}

#Preview {
    ContentView()
}
