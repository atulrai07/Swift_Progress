//
//  FoodCardView.swift
//  FoodCard
//
//  Created by Atul on 12/12/25.
//

import SwiftUI

struct FoodCardView: View {
    var foodImage : String = "Burger"
    var foodItem : String = "Burger"
    var rating : String = "4.5"
    var price : String = "$4.98"
    var description : String = "A Cheese Burger by McDonald's with grilled panner and some other stuffs that I dont know about."
    var body: some View {
        VStack{
            ZStack(alignment: .topLeading){
                Rectangle()
                    .fill(.orange)
                    .frame(width: 400, height: 520)
                    .cornerRadius(25)
                Rectangle()
                    .fill(Color.green)
                    .frame(width:80,height: 30)
                    .clipShape(Capsule())
                    .zIndex(3)
                    .offset(x:300,y:20)
                    .overlay(
                        Text("Veg")
                            .foregroundStyle(Color.white)
                            .fontWeight(.bold)
                            .offset(x:300,y:20)
                    )
                VStack(alignment: .leading){
                    Image(foodImage)
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(25)
                        .padding(10)
                        
                    HStack{
                        Text(foodItem)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .padding(10)
                        Label(rating, systemImage: "star.fill")
                            .offset(x: 190)
                            .padding(10)
                    }
                    Text(description)
                        .foregroundStyle(.white)
                        .padding(.leading,10)
                        .padding(.trailing,10)
                        .padding(.top,-10)
                    HStack{
                        Button("Order"){}
                            .padding()
                            .frame(width: 80, height: 40)
                            .foregroundStyle(Color.white)
                            .background(.green)
                            .cornerRadius(5)
                            .padding()
                        Text(price)
                            .foregroundStyle(.white)
                            .font(.largeTitle)
                            .bold(true)
                            .offset(x: 170)
                    }
                    
                }
            }
        }
    }
}

#Preview {
    FoodCardView()
}
