//
//  ContentView.swift
//  ToDolist
//
//  Created by Atul on 20/12/25.
//

import SwiftUI

struct ToDoTask: Identifiable {
    var id = UUID()
    var work: String
}

struct ProfileView: View {
    var task: ToDoTask
    var body: some View {
        ZStack {
            Rectangle()
                .fill(Color.mint.opacity(0.5))
                .frame(height: 100)
                .cornerRadius(15)

            HStack(spacing: 16) {
                Text(task.work)
                    .font(.largeTitle)
                ratingView()
                    .frame(alignment: .trailing)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

struct ContentView: View {
    @State var tasks = [
        ToDoTask(work: "DSA"),
        ToDoTask(work: "HomeWork"),
        ToDoTask(work: "Cleaning"),
        ToDoTask(work: "BagPacking")
    ]

    var body: some View {
        VStack{
            Text("TO DO")
                .font(.system(size: 42))
                .bold(true)
            ScrollView{
                VStack(spacing: 16) {
                    ForEach(tasks) { task in
                        ProfileView(task: task)
                    }
                }
                .padding()
            }
            Button{
                tasks.append(
                    ToDoTask(work: "New Task")
                )
            }label: {
                Image(systemName: "plus")
            }
            .padding()
            .background(Color.blue)
            .foregroundStyle(Color.white)
            .cornerRadius(8)
            .clipShape(Circle())
        }
        
        
    }
}

#Preview {
    ContentView()
}
