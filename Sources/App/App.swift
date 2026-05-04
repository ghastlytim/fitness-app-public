import SwiftUI

@main
struct FitnessApp: App {
    @StateObject var session = UserSession()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(session)
        }
    }
}

struct ContentView: View {
    @EnvironmentObject var session: UserSession
    
    var body: some View {
        if session.hasCompletedOnboarding {
            TabView {
                DashboardView()
                    .tabItem {
                        Label("Dashboard", systemImage: "house.fill")
                    }
                
                MealLogView()
                    .tabItem {
                        Label("Log", systemImage: "plus.circle")
                    }
                    
                FoodsView()
                    .tabItem {
                        Label("Database", systemImage: "magnifyingglass")
                    }
                
                WorkoutView()
                    .tabItem {
                        Label("Workout", systemImage: "dumbbell.fill")
                    }
                    
                ProfileView()
                    .tabItem {
                        Label("Profile", systemImage: "person.fill")
                    }
            }
            .tint(Theme.accent)
            .preferredColorScheme(.dark)
        } else {
            OnboardingView()
                .environmentObject(session)
                .preferredColorScheme(.dark)
        }
    }
}
