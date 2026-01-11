//
//  ProfilePhoto.swift
//  LayoutFundamentals
//
//  Created by Atul on 12/12/25.
//

import SwiftUI

struct ProfilePhoto: View {
    var body: some View {
        HStack{
            Image("myPhoto")
                .resizable()
                .frame(width: 80, height : 100)
                .clipShape(Circle())
            Text("         ")
            VStack{
                Text("Atul Rai")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(.black)
                Text("Android Development")
                    .foregroundStyle(.black)
                Text("iOS Developement")
                    .foregroundStyle(.black)
                Text("DSA")
                    .foregroundStyle(.black)
            }
        }
        .padding(20)
        .padding(.trailing,50)
        .background(.gray)
        .cornerRadius(25)
        VStack{
            Image("myPhoto")
                .resizable()
                .frame(width: 200, height : 250)
                .clipShape(Circle())
            Text("Atul Rai")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.white)
            Text("23SCSE1010659")
                .foregroundStyle(.white)
            Text("Good Boy")
                .foregroundStyle(.white)
        }
        .padding()
        .background(.blue.opacity(0.8))
        .cornerRadius(25)
        
    }
}

#Preview {
    ProfilePhoto()
}
