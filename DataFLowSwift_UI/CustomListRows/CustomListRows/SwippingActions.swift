//
//  SwippingActions.swift
//  CustomListRows
//
//  Created by Atul on 09/01/26.
//

import SwiftUI

struct SwippingActions: View {
    @State private var books: [Book] = DataModel.books
    var body: some View {
        List{
            ForEach(books){ book in
                BookRowView(book: book)
            }
            .swipeActions(edge:.leading){
                Button{
                    print("Star")
                }label: {
                    Image(systemName: "star.fill")
                }
                .tint(.accentColor)
            }
            .swipeActions(edge : .trailing){
                Button(role : .destructive){
                    print("Star")
                }label: {
                    Image(systemName: "trash")
                }
                .tint(.red)
            }
        }
        .toolbar{
            EditButton()
        }
    }
}

#Preview {
    SwippingActions()
}
