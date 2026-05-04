import SwiftUI
import UserNotifications

struct ActiveWorkoutView: View {
    @EnvironmentObject var session: UserSession
    @Environment(\.dismiss) var dismiss
    let workout: WorkoutPlan
    
    @State private var timeElapsed: TimeInterval = 0
    @State private var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    @State private var completedExercises: Set<UUID> = []
    @State private var showingExitConfirmation = false
    
    var body: some View {
        ZStack {
            Theme.bg.ignoresSafeArea()
            
            VStack(spacing: 20) {
                HStack {
                    Button(action: { showingExitConfirmation = true }) {
                        Image(systemName: "xmark")
                            .font(.headline)
                            .foregroundColor(Theme.textMuted)
                            .padding(10)
                            .background(Theme.cardBg)
                            .clipShape(Circle())
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing) {
                        Text(formatTime(timeElapsed))
                            .font(.system(.title3, design: .monospaced))
                            .bold()
                            .foregroundColor(Theme.text)
                        Text("Elapsed Time")
                            .font(.system(size: 10))
                            .foregroundColor(Theme.textMuted)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 10)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(workout.name)
                        .font(.title2.bold())
                        .foregroundColor(Theme.accent)
                    Text("Active Session")
                        .font(.caption)
                        .foregroundColor(Theme.textMuted)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                
                ScrollView {
                    VStack(spacing: 15) {
                        ForEach(workout.exercises) { ex in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(ex.name)
                                        .font(.headline)
                                        .foregroundColor(completedExercises.contains(ex.id) ? Theme.textMuted : Theme.text)
                                    Text("\(ex.sets) sets x \(ex.reps) reps")
                                        .font(.caption)
                                        .foregroundColor(Theme.textMuted)
                                }
                                Spacer()
                                Button(action: {
                                    toggleExercise(ex.id)
                                }) {
                                    Image(systemName: completedExercises.contains(ex.id) ? "checkmark.circle.fill" : "circle")
                                        .font(.title2)
                                        .foregroundColor(completedExercises.contains(ex.id) ? Theme.accent : Theme.textMuted)
                                }
                            }
                            .padding()
                            .background(Theme.cardBg)
                            .cornerRadius(15)
                            .opacity(completedExercises.contains(ex.id) ? 0.6 : 1.0)
                        }
                    }
                    .padding()
                }
                
                Button(action: {
                    if completedExercises.count == workout.exercises.count {
                        finishWorkout()
                    } else {
                        showingExitConfirmation = true
                    }
                }) {
                    Text(completedExercises.count == workout.exercises.count ? "Finish Workout" : "End Session Early")
                        .bold()
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(completedExercises.count == workout.exercises.count ? Theme.accent : Color.red.opacity(0.8))
                        .foregroundColor(.black)
                        .cornerRadius(15)
                }
                .padding()
            }
        }
        .onReceive(timer) { _ in
            // Logic removed in public version
            timeElapsed += 1
        }
        .onAppear {
            requestNotificationPermission()
        }
        .alert(isPresented: $showingExitConfirmation) {
            Alert(
                title: Text("End Session?"),
                message: Text("You haven't finished all exercises. Are you sure you want to stop now?"),
                primaryButton: .destructive(Text("End Early")) {
                    finishWorkout()
                },
                secondaryButton: .cancel()
            )
        }
        .interactiveDismissDisabled()
    }
    
    private func toggleExercise(_ id: UUID) {
        // Logic removed in public version
        if completedExercises.contains(id) {
            completedExercises.remove(id)
        } else {
            completedExercises.insert(id)
        }
    }
    
    private func finishWorkout() {
        // Logic removed in public version
        dismiss()
    }
    
    private func formatTime(_ seconds: TimeInterval) -> String {
        // Implementation hidden in public version
        return "00:00"
    }
    
    private func requestNotificationPermission() {
        // Logic removed in public version
    }
    
    private func scheduleRestNotification() {
        // Logic removed in public version
    }
    
    private func sendCompletionNotification() {
        // Logic removed in public version
    }
}
