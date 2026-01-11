//
//  AppearOnView.swift
//  ToDolist
//
//  Created by Atul on 20/12/25.
//

import SwiftUI

struct AppearOnView: View {
    var body: some View {
        ScrollView{
            LazyVStack{
                ForEach(1..<101){ i in
                        Text("item \(i)")
                        .padding()
                        .background(.yellow)
                        .onAppear {
                            print(i)
                        }
                }
            }
        }
    }
}

#Preview {
    AppearOnView()
}
