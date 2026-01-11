//
//  ContentView.swift
//  CustomModifiersBorderActivity
//
//  Created by Atul on 12/12/25.
//

import SwiftUI

struct Border: ViewModifier {
    var borderColor: Color = .gray
    var borderWidth: CGFloat = 2
    var cornerRadius: CGFloat = 8

    func body(content: Content) -> some View {
        content
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(borderColor, lineWidth: borderWidth)
            )
    }
}

extension View {
    func CustomBorder(color: Color = .gray,
                      width: CGFloat = 2,
                      cornerRadius: CGFloat = 8) -> some View {
        modifier(Border(borderColor: color,
                        borderWidth: width,
                        cornerRadius: cornerRadius))
    }
}

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Hello")
                .padding()
                .CustomBorder()
            Text("2nd Text")
                .padding()
                .CustomBorder(color: .blue, width: 5, cornerRadius: 10)
            Text("3rd Text")
                .padding()
                .CustomBorder(color: .mint, width: 2, cornerRadius: 10)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
