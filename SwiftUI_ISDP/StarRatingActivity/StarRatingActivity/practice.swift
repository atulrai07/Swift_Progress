//
//  ScrollView.swift
//  StarRatingActivity
//
//  Created by Atul on 20/12/25.
//

import SwiftUI

struct practice: View {
    var body: some View {
        ScrollView{
            ForEach(1..<101){ i in
                Text("Item no. \(i)")
                    .bold(true)
                    .foregroundStyle(.white)
                    .background(.tint)
            }
        }
    }
}

#Preview {
    practice()
}
