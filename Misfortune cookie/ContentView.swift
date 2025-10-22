import SwiftUI

@main
struct MisfortuneCookieApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
import SwiftUI

struct ContentView: View {
    @State private var showFortune = false
    @State private var fortuneText = ""
    @State private var isAnimating = false
    @State private var currentFrameIndex = 0
    @State private var animationTimer: Timer?

    
    let animationFrames = ["cookie_0", "cookie_1", "cookie_2", "cookie_3", "cookie_4", "cookie_5"]

   
    let fortunes = [
        "You peaked in high school.",
        "Your WiFi is more stable than your life.",
        "Better luck next century.",
        "You bring everyone so much joy... when you leave.",
        "That thing you’re avoiding? Still waiting."
    ]

    var body: some View {
        ZStack {
            backgroundColor.ignoresSafeArea()

            VStack(spacing: 30) {
                Text("🥠 Misfortune Cookie 🥠")
                    .font(.largeTitle)
                    .bold()
                    .multilineTextAlignment(.center)

               
                Image(animationFrames[currentFrameIndex])
                    .resizable()
                    .frame(width: 200, height: 200)
                    .shadow(radius: 10)
                    .onTapGesture {
                        startAnimation()
                        generateFortune()
                    }

                if showFortune {
                    Text(fortuneText)
                        .font(.title2)
                        .italic()
                        .multilineTextAlignment(.center)
                        .padding()
                        .transition(.opacity.combined(with: .scale))
                }

                if showFortune {
                    Button("Grab Another Cookie", action: {
                        startAnimation()
                        generateFortune()
                    })
                    .padding()
                    .background(Color.accentColor.opacity(0.2))
                    .cornerRadius(8)
                }
            }
            .padding()
        }
    }

   
    func startAnimation() {
        currentFrameIndex = 0
        animationTimer?.invalidate()

        animationTimer = Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { timer in
            if currentFrameIndex < animationFrames.count - 1 {
                currentFrameIndex += 1
            } else {
                timer.invalidate()
            }
        }
    }

    
    func generateFortune() {
        withAnimation(.easeIn(duration: 0.2)) {
            showFortune = false
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            fortuneText = fortunes.randomElement() ?? "Oops. No misfortunes found."
            withAnimation {
                showFortune = true
            }
            triggerFeedback()
        }
    }

    
    func triggerFeedback() {
        #if os(iOS)
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
        #endif
    }

   
    var backgroundColor: Color {
        #if os(iOS) || os(tvOS) || os(watchOS)
        return Color(UIColor.systemGray6)
        #elseif os(macOS)
        return Color(NSColor.windowBackgroundColor)
        #else
        return Color.gray
        #endif
    }
}
