//
//  ContentView.swift
//  StackVisualisationExample
//
//  Created by Atul on 27/12/25.
//

import SwiftUI

struct ContentView: View {

    @State private var stack: [Int] = []
    @State private var nextValue: Int = 1

    var body: some View {
        ScrollView(showsIndicators:false) {
            VStack(spacing: 20) {
                
                // Title
                Text("Stack Visualization")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Spacer()
                Spacer()
                
                Text("Top of Stack ↑")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                // Stack container
                VStack {
                    ForEach(stack.reversed(), id: \.self) { value in
                        StackNode(value: value)
                            .transition(.move(edge: .top).combined(with: .opacity))
                    }
                }
                .frame(width: 200)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.blue, lineWidth: 2)
                )
                
                Spacer()
                
                // Buttons
                
                Spacer()
            }
            .padding()
            .animation(.spring(), value: stack)
        }
        .overlay(
            HStack(spacing: 20) {
                
                Button(action: push) {
                    Label("Push", systemImage: "arrow.down.circle.fill")
                }
                .buttonStyle(.borderedProminent)
                
                Button(action: pop) {
                    Label("Pop", systemImage: "arrow.up.circle.fill")
                }
                .buttonStyle(.bordered)
                .disabled(stack.isEmpty)
            }
                .offset(y:-295)

        )
    }

    // MARK: - Stack Operations

    private func push() {
        withAnimation {
            stack.append(nextValue)
            nextValue += 1
        }
    }

    private func pop() {
        withAnimation {
            _ = stack.popLast()
        }
    }
}

struct StackNode: View {
    let value: Int

    var body: some View {
        Text("\(value)")
            .font(.title2)
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.blue.opacity(0.8))
            )
            .foregroundColor(.white)
            .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}
