import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var session: UserSession
    @State private var step = 1
    
    var body: some View {
        ZStack {
            Theme.bg.ignoresSafeArea()
            
            VStack(spacing: 30) {
                Text("Welcome Onboarding Showcase")
                    .font(.title).bold()
                
                Text("Onboarding logic and data entry removed in public version")
                    .font(.subheadline)
                    .foregroundColor(Theme.textMuted)
                
                Spacer()
                
                Button(action: {
                    // Logic removed
                }) {
                    Text("Sample Button")
                        .bold()
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Theme.accent)
                        .foregroundColor(.black)
                        .cornerRadius(15)
                }
            }
            .padding()
        }
    }
}
