//
//  ContentView.swift
//  ViewSizing
//
//  Created by SidMoon on 21/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        //        VStack{
        ////            Rectangle()
        ////                .fill(.cyan)
        //            Text("Hello")
        //                .padding()
        //                .background(.teal)
        //                .fixedSize()
        //
        //        }
        //        //.frame(width: 300, height: 300)
        //        padding()
        //        .border(.red)
        //    }
        
//        VStack{
//            Text("This text does not wraps because child choses its natural size(.fixedSize()")
//                .padding()
//                .background(Color.yellow)
//                .fixedSize()
//        }
//        .padding()
//        .frame(width:150, height:150)
//        .background(Color.green)
        
//        VStack{
//            Color.orange.opacity(0.5)
//                //.frame(minWidth: 120)
//                //.frame(maxWidth: 150)
//                .frame(minWidth: 50, idealWidth: 150, maxWidth: 250)
//                .border(.red)
//        }
//        .frame(width: 300)
//        .border(.black)
        
        VStack(){
            VStack{
                HStack{
                    Text("Placed at trailing (right side)")
                        .padding()
                        .background(.green)
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .border(.red)
            }
            
            Text("Top")
                .padding()
                .background(.blue)
            Spacer()
                .frame(maxWidth: .infinity)
                .background(.orange)
            Text("Bottom")
                .padding()
                .background(.green)
        }
        .frame(height:300)
        .border(.red)
        .padding()
    }
}

#Preview {
    ContentView()
}
