//
//  ContentView.swift
//  CustomModifiersActivity
//
//  Created by Atul on 12/12/25.
//

import SwiftUI

struct Photo : ViewModifier{
    func body(content: Content) -> some View {
        content
            .overlay(
                Image(systemName: "person.fill")
                    .resizable()
                    .frame(width: 60,height: 60)
                    .clipShape(Circle())
            )
    }
}
extension View {
    func PhotoOver() -> some View {
        modifier(Photo())
    }
}

struct Photo2 : ViewModifier{
    func body(content: Content) -> some View {
        content
            .overlay(
                Image(systemName: "person.fill")
                    .resizable()
                    .frame(width: 60,height: 60)
                    .foregroundStyle(.white)
                    .clipShape(Circle())
            )
    }
}
extension View {
    func PhotoOver2() -> some View {
        modifier(Photo2())
    }
}

struct ContentView: View {
    var body: some View {
        VStack {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
//            Text("Hello, world!")
            Circle()
                .fill(.gray.opacity(0.3))
                .frame(height: 70)
                .PhotoOver()
            Circle()
                .fill(.black)
                .frame(height: 70)
                .PhotoOver2()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
