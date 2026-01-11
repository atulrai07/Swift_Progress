//
//  ContentView.swift
//  CustomListRows
//
//  Created by Probeer on 08/01/26.
//

import SwiftUI

struct BubbleFilterBar: View {
    @Binding var selectedGenre: Genre

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(Genre.allCases, id: \.self) { genre in
                    BubbleFilter(
                        genreText: genre.rawValue,
                        isSelected: selectedGenre == genre
                    )
                    .onTapGesture {
                        selectedGenre = genre
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}

struct ContentView: View {
    @State private var books: [Book] = DataModel.books
    @State private var searchText: String = ""
    @State private var selectedGenre: Genre = .all

    var filteredBooks: [Book] {
        books.filter { book in
            let searchMatches =
                searchText.isEmpty ||
                book.name.localizedStandardContains(searchText) ||
                book.author.localizedStandardContains(searchText)

            let genreMatches =
                selectedGenre == .all || book.genre == selectedGenre

            return searchMatches && genreMatches
        }
    }

    var body: some View {
        VStack {
            TextField("Search by book or author name", text: $searchText)
                .padding()
                .textFieldStyle(.roundedBorder)

            BubbleFilterBar(selectedGenre: $selectedGenre)

            List {
                ForEach(filteredBooks) { book in
                    BookRowView(book: book)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
