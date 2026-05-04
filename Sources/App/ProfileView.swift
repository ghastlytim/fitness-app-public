import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var session: UserSession
    @State private var showingWeightEntry = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.bg.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        VStack(spacing: 15) {
                            HStack {
                                Image(systemName: "person.circle.fill")
                                    .font(.system(size: 60))
                                    .foregroundColor(Theme.accent)
                                VStack(alignment: .leading) {
                                    Text("Showcase User")
                                        .font(.title3.bold())
                                        .foregroundColor(Theme.text)
                                    Text("Adult • Male")
                                        .font(.caption)
                                        .foregroundColor(Theme.textMuted)
                                }
                                Spacer()
                            }
                            
                            Divider().background(Theme.textMuted.opacity(0.3))
                            
                            HStack {
                                InfoItem(label: "Height", value: "--'--\"")
                                InfoItem(label: "Current", value: "-- lbs")
                                InfoItem(label: "Target", value: "-- lbs")
                            }
                        }
                        .padding()
                        .background(Theme.cardBg)
                        .cornerRadius(20)
                        
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Fitness Goals").font(.headline).foregroundColor(Theme.text)
                            Text("Goal setting logic removed in public version")
                                .font(.caption)
                                .foregroundColor(Theme.textMuted)
                        }
                        .padding()
                        .background(Theme.cardBg)
                        .cornerRadius(20)
                        
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Weight History").font(.headline).foregroundColor(Theme.text)
                            Text("History tracking removed in public version")
                                .font(.caption)
                                .foregroundColor(Theme.textMuted)
                        }
                        .padding()
                        .background(Theme.cardBg)
                        .cornerRadius(20)
                        
                        Spacer(minLength: 50)
                    }
                    .padding()
                }
            }
            .navigationTitle("Profile")
        }
    }
}

struct InfoItem: View {
    let label: String
    let value: String
    var body: some View {
        VStack {
            Text(label).font(.caption2).foregroundColor(Theme.textMuted)
            Text(value).font(.subheadline.bold()).foregroundColor(Theme.text)
        }
        .frame(maxWidth: .infinity)
    }
}
