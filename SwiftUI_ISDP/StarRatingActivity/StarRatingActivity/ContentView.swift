//
//  ContentView.swift
//  StarRatingActivity
//
//  Created by Atul on 20/12/25.
//

import SwiftUI

struct ContentView: View {
    @State var star : String = "star"
    @State var rating : Int = 1
    var body: some View {
        HStack {
            ForEach(1..<6){ i in
                Button{
                    rating = i
                }label: {
                    Image(systemName: star)
                        .font(.system(size: 30))
                        .symbolVariant(
                            i <= rating ? .fill : .none
                        )
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
