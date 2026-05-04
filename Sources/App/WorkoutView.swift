import SwiftUI

struct WorkoutView: View {
    @EnvironmentObject var session: UserSession
    @State private var showingEditor = false
    @State private var showingSchedule = false
    @State private var showingCoachTip = false
    @State private var showingGenerator = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.bg.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        Button(action: { showingCoachTip = true }) {
                            HStack {
                                Image(systemName: "sparkles")
                                Text("Coach Tip: Placeholder")
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                            .padding()
                            .background(Theme.accent.opacity(0.1))
                            .cornerRadius(12)
                        }
                        .padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 15) {
                            HStack {
                                Text("Today's Workout").font(.headline)
                                Spacer()
                                Button("Change Schedule") { showingSchedule = true }
                            }
                            
                            Text("Workout logic removed in public version")
                                .font(.caption)
                                .foregroundColor(Theme.textMuted)
                        }
                        .padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 15) {
                            HStack {
                                Text("My Workout Plans").font(.headline)
                                Spacer()
                                Button(action: { showingEditor = true }) {
                                    Image(systemName: "plus.circle.fill")
                                }
                            }
                            
                            Text("Plans list removed in public version")
                                .font(.caption)
                                .foregroundColor(Theme.textMuted)
                            
                            Button(action: { showingGenerator = true }) {
                                Text("Generate Personalized Workout")
                                    .font(.subheadline.bold())
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Theme.accent.opacity(0.2))
                                    .cornerRadius(12)
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Workout Showcase")
            .sheet(isPresented: $showingEditor) { Text("Editor hidden") }
            .sheet(isPresented: $showingSchedule) { Text("Schedule hidden") }
            .sheet(isPresented: $showingCoachTip) { Text("Coach Tip hidden") }
            .sheet(isPresented: $showingGenerator) { Text("Generator hidden") }
        }
    }
}
