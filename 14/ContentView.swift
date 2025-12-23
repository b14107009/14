//
//  ContentView.swift
//  14
//
//  Created by 李玥霖 on 2025/12/22.
//

import SwiftUI

struct Drink: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let iconName: String
    let color: Color
    let description: String
}

struct ContentView: View {

    let drinks: [Drink] = [
        Drink(name: "珍珠奶茶", iconName: "珍珠奶茶", color: .brown, description: "享受咀嚼的樂趣！"),
        Drink(name: "冰拿鐵", iconName: "冰拿鐵", color: .beige, description: "來點咖啡因提神。"),
        Drink(name: "水果茶", iconName: "水果茶", color: .orange, description: "清爽解渴首選。"),
        Drink(name: "氣泡水", iconName: "氣泡水", color: .blue, description: "健康無負擔。"),
        Drink(name: "抹茶拿鐵", iconName: "抹茶拿鐵", color: .green, description: "濃郁的日式風味。"),
        Drink(name: "可樂", iconName: "可樂", color: .red, description: "偶爾放縱一下！")
    ]
    

    @State private var selectedDrink: Drink?
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            Color(UIColor.systemGroupedBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                
                Text("今天喝什麼？")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(.primary)
 
                if let drink = selectedDrink {
                    VStack(spacing: 20) {
                        Image(drink.iconName)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200, height: 200)
                            .shadow(radius: 5)
                            .padding()
                        
                        Text(drink.name)
                            .font(.system(size: 32, weight: .heavy))
                            .foregroundStyle(.black.opacity(0.9))
                        
                        Text(drink.description)
                            .font(.headline)
                            .foregroundStyle(.black.opacity(0.9))
                    }
                    .frame(width: 300, height: 350)
                    .background(drink.color)
                    .cornerRadius(25)
                    .shadow(color: drink.color.opacity(0.4), radius: 10, x: 0, y: 10)
                    .scaleEffect(isAnimating ? 1.0 : 0.8)
                    .opacity(isAnimating ? 1.0 : 0.0)
                    .animation(.spring(response: 0.5, dampingFraction: 0.6), value: isAnimating)
                    .id(drink.id) //
                } else {
                  
                    VStack {
                        Image(systemName: "questionmark.circle.fill")
                            .resizable()
                            .frame(width: 100, height: 100)
                            .foregroundStyle(.gray)
                        Text("點擊按鈕開始")
                            .font(.title2)
                            .foregroundStyle(.secondary)
                    }
                    .frame(width: 300, height: 350)
                    .background(Color.white)
                    .cornerRadius(25)
                    .shadow(radius: 5)
                }
                
                Spacer().frame(height: 20)
                
                // 隨機按鈕
                Button(action: pickRandomDrink) {
                    HStack {
                        Image(systemName: "dice.fill")
                        Text("幫我選一杯！")
                            .fontWeight(.bold)
                    }
                    .font(.title2)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .cornerRadius(15)
                    .padding(.horizontal, 40)
                    .shadow(radius: 5)
                }
            }
        }
    }
    

    func pickRandomDrink() {

        withAnimation {
            isAnimating = false
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
    
            var newDrink: Drink?
            repeat {
                newDrink = drinks.randomElement()
            } while newDrink == selectedDrink && drinks.count > 1
            
            selectedDrink = newDrink
            
            withAnimation {
                isAnimating = true
            }
        }
    }
}

extension Color {
    static let beige = Color(red: 0.96, green: 0.96, blue: 0.86)
}

#Preview {
    ContentView()
}
