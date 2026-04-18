//
//  DiceView.swift
//  Random
//
//  Created by Mathieu Cardaropoli on 12/05/2025.
//

import SwiftUI

struct DiceView: View {
    
    @State private var number = 0
    @State private var animate = false
    
    private func randomNumber() -> Int {
        Int.random(in: 1..<13)
    }
    
    private func rollDice() {
        number = Int.random(in: 1...12)
        animate = true
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()

        Task {
            try? await Task.sleep(nanoseconds: 600_000_000) // 0.6s
            animate = false

            try? await Task.sleep(nanoseconds: 30_000_000_000) // 30s
            if !animate { number = 0 }
        }
    }
    
    var body: some View {
        ZStack{
            
            LinearGradient(gradient: Gradient(colors: [.teal, .clear]),
                                       startPoint: .topLeading,
                                       endPoint: .bottomTrailing)
                        .opacity(1.0 * (animate ? 0.9 : 1))
                        .ignoresSafeArea()
            VStack(spacing: 40) {
                
                Button(action: {
                    rollDice()
                }) {
                    Text("Lancer")
                        .foregroundStyle(.black)
                        .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 4)

                        .font(.system(size: 40, weight: .bold, design: .default))
                        .foregroundColor(.white)
                        .scaleEffect(animate ? 1.1 : 1.0)
                        .animation(.smooth(duration: 0.4), value: animate)
                        
                }
                .buttonStyle(.bordered)
                .controlSize(.large)
                .font(.title2.weight(.semibold))
               
                VStack(spacing: 50){
                    
                    Text(number == 0 ? "🎲" : "\(number)")
                        .scaleEffect(animate ? 1.1 : 1.0)
                        .animation(.smooth(duration: 0.3), value: animate)
                        .font(.system(size: 80, weight: .bold, design: .rounded))
                        .foregroundColor(.black)
                        .padding(10)
                        .cornerRadius(10)
                }
            }
        }
    }
}

#Preview("Light") {
    DiceView()
        .environment(\.colorScheme, .light)
}

#Preview("Dark") {
    DiceView()
        .environment(\.colorScheme, .dark)

    }
