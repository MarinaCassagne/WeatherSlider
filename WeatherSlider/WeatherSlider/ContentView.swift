//
//  ContentView.swift
//  WeatherSlider
//
//  Created by Apprenant 91 on 19/06/2025.
//

import SwiftUI

struct ContentView: View {
    @State var temp: Double = 10
    var body: some View {
        
        VStack {
       
            
            Text("\(Int(temp))°C")
                .font(.system(size: 100))
                .foregroundColor(.gray)
                        
            switch (temp) {
            case -20...0:
                Text("🥶")
                    .font(.system(size: 100))
                
                LinearGradient(gradient:Gradient(colors: [Color.blue,Color.white,]), startPoint: .bottom, endPoint: .top)
                    .ignoresSafeArea()
                // Comment mettre en arrière plan avec le switch?
                
            case 0...15:
                Text("😶‍🌫️")
                    .font(.system(size: 100))
                
            case 15...20:
                Image(systemName:"motorcycle.fill")
                
            case 30...40:
                Text("🥵")
                    .font(.system(size: 100))
                
            default:
                Text("Température inconnu")
            }
            Slider(value: $temp, in: -20...50, step: 10)
                      
        }
    }
}

#Preview {
    ContentView()
}
