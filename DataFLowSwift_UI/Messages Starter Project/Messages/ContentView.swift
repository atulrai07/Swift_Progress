//
//  ContentView.swift
//  Messages
//
//  Created by Atul on 09/01/26.
//

import SwiftUI

struct ContentView: View {
    @State private var messages: [Message] = DataModel.messages
//    func sortMessages(){
//        messages.sort {
//            if $0.isPinned != $1.isPinned{
//                return true
//            }
//            return $0.isPinned && !$1.isPinned
//        }
//    }

    var body: some View {
        VStack(alignment: .leading) {
            Text("Messages")
                .font(.largeTitle.bold())
                .padding()
            List {
                ForEach($messages) { $message in
                    MessageRowView(message: message)
                    .swipeActions(edge:.leading){
                        Button{
                            message.isRead.toggle()
                        }label: {
                            Image(systemName: message.isRead ? "message.badge":"checkmark.message")
                        }
                        .tint(.accentColor)
                    }
                    
                    .swipeActions(edge : .trailing){
                        Button(role : .destructive){
                            if let index = messages.firstIndex(where: { $0.id == message.id }) {
                                messages.remove(at: index)
                            }
                        }label: {
                            Image(systemName: "trash")
                        }
                        .tint(.red)
                        
                    }
                    .swipeActions(edge : .trailing){
                        Button{
                            message.isAlertHidden.toggle()
                        }label:{
                            Image(systemName: message.isAlertHidden ? "bell.badge.slash":"bell.badge")
                                .tint(.accentColor)
                        }
                    }
                    .contextMenu {
                        Button {
                            message.isPinned.toggle()

                            messages.sort { first, second in
                                if first.isPinned != second.isPinned {
                                    return first.isPinned && !second.isPinned
                                }
                                return first.timestamp > second.timestamp
                            }
                        }label: {
                            Label(message.isPinned ? "Unpin":"Pin", systemImage: message.isPinned ? "pin.slash" : "pin")
                        }
                        
                        Button{
                            message.isRead.toggle()
                        }label: {
                            Label(message.isRead ? "Unread":"Read", systemImage: message.isRead ? "message.badge":"checkmark.message")
                        }
                    }
                    
                }
                .padding(.leading,-10)
                .padding(.trailing,-10)
            }
            .toolbar{
                EditButton()
            }
            
            .padding(-15)
        }
    }
}

#Preview {
    ContentView()
}

