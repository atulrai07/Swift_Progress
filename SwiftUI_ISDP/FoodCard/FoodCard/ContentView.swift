//
//  ContentView.swift
//  FoodCard
//
//  Created by Atul on 12/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading) {
            FoodCardView(price: "$4.99")
        }
    }
}

#Preview {
    ContentView()
}
