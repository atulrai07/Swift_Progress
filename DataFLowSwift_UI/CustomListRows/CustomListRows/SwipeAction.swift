//
//  SwipeAction.swift
//  CustomListRows
//
//  Created by Atul on 09/01/26.
//

import SwiftUI

struct SwipetoDelete: View {
    @State private var books: [Book] = DataModel.books
    
    var body: some View {
        List {
            ForEach(books) { book in BookRowView(book: book)
            }
            .onDelete(perform: deleteItems)
            
        }
    }
    func deleteItems(offsets: IndexSet) {
        books.remove(atOffsets: offsets)
    }
}

#Preview {
    SwipetoDelete()
}
