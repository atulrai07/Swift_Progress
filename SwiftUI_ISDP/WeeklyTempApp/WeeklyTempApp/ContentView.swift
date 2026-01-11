//
//  ContentView.swift
//  WeeklyTempApp
//
//  Created by Atul on 10/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Weekly Weather")
                .font(Font.largeTitle.bold())
                .foregroundStyle(Color.blue)
            HStack{
                WeatherView(day: "Mon",icon: "cloud.rain",weather: "Rainy",low: 25, high: 30)
                WeatherView(day: "Tue",icon: "sun.max",weather: "Sunny",low: 29, high: 35)
                WeatherView(day: "Wed",icon: "wind",weather: "Windy",low: 20, high: 25)
            }
            HStack{
                WeatherView(day: "Thrus",icon: "wind",weather: "Windy",low: 20, high: 25)
                WeatherView(day: "Fri",icon: "cloud.rain",weather: "Rainy",low: 29, high: 35)
                WeatherView(day: "Sat",icon: "sun.max",weather: "Sunny",low: 29, high: 35)
            }
            HStack{
                WeatherView(day: "Sun",icon: "cloud.rain",weather: "Rainy",low: 25, high: 30)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
