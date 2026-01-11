//
//  ZStackActivity2.swift
//  LayoutFundamentals
//
//  Created by Atul on 12/12/25.
//

import SwiftUI

struct ZStackActivity2: View {
    var body: some View {
        ZStack{
            Circle()
                .frame(width: 260, height: 360)
            Image("myPhoto")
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
    }
}

#Preview {
    ZStackActivity2()
}
