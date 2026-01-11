//
//  MessageRowView.swift
//  Messages
//
//  Created by Atul on 09/01/26.
//

import SwiftUI

extension Date {
    func formattedDate() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, yyyy"
        return formatter.string(from: self)
    }
}


struct MessageRowView: View {
    let message : Message
    
    var body: some View {
        HStack(alignment:.top){
            Circle()
                .fill(message.isRead ? .white.opacity(0) : .blue)
                .frame(width:10,height:10)
                .offset(y:43.5)
            Image(message.contact.image)
                .resizable()
                .frame(width: 80, height: 95)
                .cornerRadius(15)
            VStack(alignment: .leading,spacing:7){
                Text(message.contact.name)
                    .font(.title3.bold(true))
                Text(message.content)
            }
            Spacer()
            VStack(alignment:.trailing,spacing:7){
                Text(message.timestamp.formattedDate())
                HStack(spacing:13) {
                    Image(systemName: message.isAlertHidden ? "bell" : "bell.slash")
                        .imageScale(.medium)
                        .foregroundStyle(.tint)
                    Image(systemName: message.isPinned ? "pin" : "pin.slash")
                        .imageScale(.medium)
                        .foregroundStyle(.tint)
                }

            }
        }
        .frame(height: 100)
    }

}

#Preview {
    MessageRowView(message: DataModel.messages[2])
}
