//
//  ContentView.swift
//  StudentHub
//
//  Created by Atul on 10/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Student")
                .font(.largeTitle)
            StudentView(currentStudent: Student(firstName: "Atul", lastName: "Rai", age: 20))
            StudentView(currentStudent: Student( firstName: "Shailesh", lastName: "Kumar", age: 22))
            StudentView(currentStudent: Student( firstName: "Mamoon", lastName: "Sidd", age: 20))
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
