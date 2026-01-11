//
//  FiveHStackView.swift
//  ProfileMenu
//
//  Created by Atul on 20/12/25.
//

import SwiftUI

struct Friend: Identifiable {
    var id = UUID()
    var image: String
    var name: String
}

struct ProfileView: View {
    var friend: Friend

    var body: some View {
        ZStack {
            Rectangle()
                .fill(Color.mint.opacity(0.5))
                .frame(height: 100)
                .cornerRadius(15)

            HStack(spacing: 16) {
                Image(friend.image)
                    .resizable()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())

                Text(friend.name)
                    .font(.largeTitle)
                ratingView()
                    .frame(alignment: .trailing)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

struct FiveHStackView: View {
    @State var friends = [
        Friend(image: "userPhoto", name: "Atul Rai"),
        Friend(image: "userPhoto", name: "Nalin"),
        Friend(image: "userPhoto", name: "Shailesh"),
        Friend(image: "userPhoto", name: "Mamoon")
    ]

    var body: some View {
        ScrollView{
            VStack(spacing: 16) {
                Text("Friends List")
                    .font(.system(size: 42))
                    .bold(true)
                          
                ForEach(friends) { friend in
                    ProfileView(friend: friend)
                }
                Button("Add Friend") {
                    friends.append(
                        Friend(image: "userPhoto", name: "New Friend")
                    )
                }
                .padding()
                .background(Color.blue)
                .foregroundStyle(Color.white)
                .cornerRadius(8)
            }
            .padding()
        }
        
    }
}

#Preview {
    FiveHStackView()
}
