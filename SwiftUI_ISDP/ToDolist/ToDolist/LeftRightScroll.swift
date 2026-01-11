//
//  LeftRightScroll.swift
//  ToDolist
//
//  Created by Atul on 20/12/25.
//

import SwiftUI

struct LeftRightScroll: View {
    var body: some View {
        VStack{
            Text("Dinner")
                .font(Font.largeTitle)
                .bold(true)
                .padding()
            ScrollView(){
                VStack(alignment:.leading){
                    Text("Restaurants 1")
                    ScrollView(.horizontal){
                        HStack{
                            Rectangle()
                                .frame(width: 200, height: 150)
                            Rectangle()
                                .frame(width: 200, height: 150)
                            Rectangle()
                                .frame(width: 200, height: 150)
                        }
                    }
                    Text("Restaurants 2")
                    ScrollView(.horizontal){
                        HStack{
                            Rectangle()
                                .frame(width: 200, height: 150)
                            Rectangle()
                                .frame(width: 200, height: 150)
                            Rectangle()
                                .frame(width: 200, height: 150)
                        }
                    }
                    Text("Restaurants 3")
                    ScrollView(.horizontal){
                        HStack{
                            Rectangle()
                                .frame(width: 200, height: 150)
                            Rectangle()
                                .frame(width: 200, height: 150)
                            Rectangle()
                                .frame(width: 200, height: 150)
                        }
                    }
                    Text("Restaurants 4")
                    ScrollView(.horizontal){
                        HStack{
                            Rectangle()
                                .frame(width: 200, height: 150)
                            Rectangle()
                                .frame(width: 200, height: 150)
                            Rectangle()
                                .frame(width: 200, height: 150)
                        }
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    LeftRightScroll()
}
