//
//  LetterView.swift
//  Random
//
//  Created by Mathieu Cardaropoli on 22/05/2025.
//



import SwiftUI

struct LetterView: View {
    
    @State private var letter: String = ""
    @State private var animate = false
    @State private var excludedLetters : Set<Character> = []
    let allLetters: [Character] = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
    @State private var remainingLetters: Set<Character> = []
    
    
    func randomLetter() -> String {
        if remainingLetters.isEmpty {
            remainingLetters = Set(allLetters)
        }
        remainingLetters.subtract(excludedLetters)
        guard let pick = remainingLetters.randomElement() else { return "" }
        // Retire la lettre tirée de la pioche pour éviter de la reprendre
        remainingLetters.remove(pick)
        return String(pick)
    }
    
    var body: some View {
        
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.orange, .pink]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
            .opacity(1.0 * (animate ? 0.9 : 1))
            .ignoresSafeArea()
            .opacity(0.8)
            
            VStack(spacing :60) {
                
                Button(action: {
                    letter = randomLetter()
                    if letter.isEmpty {
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        return
                    }
                    animate = true
                    
                    UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                        animate = false
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 30) {
                        letter = ""
                    }
                    
                }) {
                    Text("Tirer")
                        .font(.system(size: 40, weight: .bold, design: .default))
                        .foregroundColor(.black)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 5)
                        .background(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .fill(.ultraThinMaterial)
                                .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 3)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .stroke(.white.opacity(0.10), lineWidth: 1)
                        )
                        .shadow(color: .black.opacity(0.15), radius: 11, x: 0, y: 5)
                        .scaleEffect(animate ? 1.1 : 1.0)
                        .animation(.easeOut(duration : 0.4), value: animate)
                }
                .buttonStyle(.borderless)
                .disabled(Set(allLetters).subtracting(excludedLetters).isEmpty && remainingLetters.isEmpty)
                
                let columns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 6)
                
                LazyVGrid(columns: columns, spacing: 8) {
                    ForEach(allLetters, id: \.self) { ch in
                        // État d'exclusion de la lettre courante
                        let isExcluded = excludedLetters.contains(ch)
                        Button {
                            if isExcluded {
                                excludedLetters.remove(ch)
                            } else {
                                excludedLetters.insert(ch)
                            }
                        } label: {
                            Text(String(ch))
                                .font(.system(size: 17, weight: .bold))
                                .frame(maxWidth: .infinity, minHeight: 44)
                                .background(isExcluded ? Color.red.opacity(0.25) : Color.green.opacity(0.25))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(isExcluded ? Color.red : Color.green, lineWidth: 1)
                                )
                                .cornerRadius(8)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .onChange(of: excludedLetters) { _, _ in
                    remainingLetters = Set(allLetters).subtracting(excludedLetters)
                }
                .padding(.horizontal)
                
                Text(letter.isEmpty ? "🔠" : letter)
                    .font(.system(size: 80, weight: .bold, design: .rounded))
                    .foregroundColor(.black)
                    .padding(10)
                    .cornerRadius(10)
                    .scaleEffect(animate ? 1.1 : 1.0)
                    .animation(.easeOut(duration: 0.4), value: animate)
            }
        }
    }
}


#Preview {
    LetterView()
}

