//
//  editActions.swift
//  CustomListRows
//
//  Created by Atul on 09/01/26.
//

import SwiftUI
struct editAction: View {
    @State private var books: [Book] = DataModel.books
    var body: some View {
        NavigationStack {
            List {
                ForEach($books, editActions: .all) {
                    $book in BookRowView(book: book)
                }
            }
            .toolbar {
                EditButton()
            }
        }
    }
}
#Preview {
    editAction()
}
