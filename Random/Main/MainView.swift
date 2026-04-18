import SwiftUI

struct MainView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                // Dégradé combiné
                LinearGradient(
                    gradient: Gradient(colors: [.teal, .blue, .orange, .pink]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 24) {
                    Spacer(minLength: 40)
                    Text(String(localized: "Choisis"))
                        .font(.largeTitle.weight(.semibold))
                        .foregroundStyle(.primary)
                    
                    Spacer()

                    NavigationLink(destination: DiceView()) {
                        MenuButton(systemImage: "dice", title: String(localized: "Lancer de dés"))
                    }
                    

                    NavigationLink(destination: LetterView()) {
                        MenuButton(systemImage: "characters.uppercase", title: String(localized: "Lettre aléatoire"))
                    }
                    
                    Spacer()
                    
                    Text("Skippy ©")
                            .foregroundStyle(.secondary)
                            .font(.footnote)

                    Spacer()

                }
                .padding()
                .frame(maxWidth: 600)
            }
        }
    }
}

#Preview("Light") {
    MainView()
        .environment(\.colorScheme, .light)
}

#Preview("Dark") {
    MainView()
        .environment(\.colorScheme, .dark)
}

struct MenuButton: View {
    let systemImage: String
    let title: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.title3)
            Text(title)
                .font(.title3.weight(.medium))
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .foregroundStyle(.primary)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
        .accessibilityLabel(Text(title))
    }
}
