//
//  OnMoveModifier.swift
//  CustomListRows
//
//  Created by Atul on 09/01/26.
//

import SwiftUI

struct OnMoveModifier: View {
    @State private var books: [Book] = DataModel.books
    var body: some View {
        NavigationStack{
            List(){
                ForEach(books){books in
                    BookRowView(book: books)
                }
                .onMove(perform: moveItem)
            }
            .toolbar{
                EditButton()
            }
        }
    }
    func moveItem(offsets : IndexSet, destination : Int){
        books.move(fromOffsets: offsets, toOffset: destination)
    }
}

#Preview {
    OnMoveModifier()
}
