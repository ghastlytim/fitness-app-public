import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var session: UserSession
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.bg.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 25) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Hello, User")
                                    .font(.title2.bold())
                                    .foregroundColor(Theme.accent)
                                Text("Showcase Dashboard")
                                    .font(.caption)
                                    .foregroundColor(Theme.textMuted)
                            }
                            Spacer()
                            Image(systemName: "person.circle.fill")
                                .font(.system(size: 40))
                                .foregroundColor(Theme.accent)
                        }
                        .padding(.horizontal)
                        
                        VStack(spacing: 20) {
                            ZStack {
                                Circle()
                                    .stroke(Theme.cardBg, lineWidth: 20)
                                Circle()
                                    .trim(from: 0, to: 0.7)
                                    .stroke(Theme.accent, style: StrokeStyle(lineWidth: 20, lineCap: .round))
                                    .rotationEffect(.degrees(-90))
                                
                                VStack {
                                    Text("--")
                                        .font(.system(size: 40, weight: .bold, design: .rounded))
                                        .foregroundColor(Theme.text)
                                    Text("kcal left")
                                        .font(.caption)
                                        .foregroundColor(Theme.textMuted)
                                }
                            }
                            .frame(width: 200, height: 200)
                            .padding(.vertical)
                            
                            Text("Real-time progress logic removed in public version")
                                .font(.caption2)
                                .foregroundColor(Theme.textMuted)
                        }
                        .padding()
                        .background(Theme.cardBg)
                        .cornerRadius(25)
                        .padding(.horizontal)
                        
                        VStack(spacing: 15) {
                            HStack {
                                Image(systemName: "figure.walk")
                                    .font(.title2)
                                    .foregroundColor(Theme.accent)
                                Text("Step Tracking (Demo)")
                                Spacer()
                                Text("----")
                                    .font(.system(size: 32, weight: .bold, design: .rounded))
                                    .foregroundColor(Theme.textMuted)
                            }
                        }
                        .padding()
                        .background(Theme.cardBg)
                        .cornerRadius(25)
                        .padding(.horizontal)

                        Spacer(minLength: 50)
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Dashboard")
            .navigationBarHidden(true)
        }
    }
}
