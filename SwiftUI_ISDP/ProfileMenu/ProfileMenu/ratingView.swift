//
//  ratingView.swift
//  ProfileMenu
//
//  Created by Atul on 20/12/25.
//

import SwiftUI

struct ratingView: View {
    @State var star : String = "star"
    @State var rating : Int = 1
    var body: some View {
        HStack(spacing:2) {
            ForEach(1..<6){ i in
                Button{
                    rating = i
                }label: {
                    Image(systemName: star)
                        .font(.system(size: 12))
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
    ratingView()
}
