//
//  WeatherView.swift
//  WeeklyTempApp
//
//  Created by Atul on 10/12/25.
//

import SwiftUI

struct WeatherView: View {
    var day : String = "Mon"
    var icon : String = "cloud.rain"
    var weather : String = "rainy"
    var low : Int = 25
    var high : Int = 30
    
    var body: some View {
        VStack{
            Text(day)
                .font(.headline)
            Image(systemName : icon)
                .resizable()
                .frame(width: 50, height: 50)
                .foregroundStyle(Color.blue)
            Text(weather)
                .font(Font.caption2)
            Text("Low \(low)")
            Text("High \(high)")
        }
        .padding()
        .border(.black)
        
    }
}

#Preview {
    WeatherView()
}
