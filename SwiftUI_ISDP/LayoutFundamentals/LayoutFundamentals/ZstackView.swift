//
//  ZstackView.swift
//  LayoutFundamentals
//
//  Created by Atul on 12/12/25.
//

import SwiftUI

struct ZstackView: View {
    var body: some View {
        ZStack(){
            
            Rectangle()
                .fill(.orange)
                .cornerRadius(25)
                .frame(height:200)
                .padding()
            HStack(spacing:30){
                Rectangle()
                    .fill(Color.white)
                    .frame(width:205, height:155)
                    .cornerRadius(30)
                    .overlay(
                        Image("IdliImage")
                            .resizable()
                            .frame(width:200, height:150)
                            .cornerRadius(25)
                    )
                
                VStack(alignment:.leading){
                    Text("Idli Sambhar")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                    Capsule()
                        .fill(Color.green)
                        .frame(width: 50, height: 25)
                        .overlay(
                            Text("Veg")
                                .foregroundStyle(.white)
                        )
                }
                
            }
        }
    }
}

#Preview {
    ZstackView()
}
