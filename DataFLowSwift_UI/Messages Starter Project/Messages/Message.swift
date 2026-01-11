//
//  Message.swift
//  Messages
//
//  Created by Atul on 09/01/26.
//

import Foundation

struct Contact: Identifiable{
    var id = UUID()
    var name: String
    var image: String
}

struct Message: Identifiable {
    var id = UUID()
    var contact: Contact
    var content: String
    var timestamp: Date
    var isPinned: Bool = false
    var isRead: Bool = false
    var isAlertHidden: Bool = false
}
