import SwiftUI

struct PlannerView: View {
    @State private var heightFt = 6
    @State private var heightIn = 3
    @State private var weight = 200.0
    @State private var age = 15
    @State private var ageCategory = AgeCategory.teen
    @State private var gender = Gender.male
    @State private var activity = ActivityLevel.moderate
    @State private var weeklyGoal = 0.5
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.bg.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Fitness Planner").font(.title2).bold().foregroundColor(Theme.accent)
                            
                            HStack {
                                VStack(alignment: .leading) {
                                    Text("Height (ft)").font(.caption).foregroundColor(Theme.textMuted)
                                    Stepper("\(heightFt) ft", value: $heightFt, in: 4...7)
                                }
                                VStack(alignment: .leading) {
                                    Text("Height (in)").font(.caption).foregroundColor(Theme.textMuted)
                                    Stepper("\(heightIn) in", value: $heightIn, in: 0...11)
                                }
                            }
                            
                            VStack(alignment: .leading) {
                                Text("Weight (lbs): \(Int(weight))").font(.caption).foregroundColor(Theme.textMuted)
                                Slider(value: $weight, in: 80...400, step: 1)
                            }
                            
                            VStack(alignment: .leading) {
                                Text("Age: \(age)").font(.caption).foregroundColor(Theme.textMuted)
                                Stepper("Age", value: $age, in: 13...100)
                            }
                            
                            Picker("Age Category", selection: $ageCategory) {
                                ForEach(AgeCategory.allCases, id: \.self) { cat in
                                    Text(cat.rawValue).tag(cat)
                                }
                            }.pickerStyle(.segmented)
                            
                            Picker("Gender", selection: $gender) {
                                ForEach(Gender.allCases, id: \.self) { gen in
                                    Text(gen.rawValue).tag(gen)
                                }
                            }.pickerStyle(.segmented)
                            
                            Picker("Activity", selection: $activity) {
                                ForEach(ActivityLevel.allCases, id: \.self) { act in
                                    Text(act.rawValue).tag(act)
                                }
                            }.pickerStyle(.menu)
                            
                            VStack(alignment: .leading) {
                                Text("Weekly Goal (lbs/wk): \(String(format: "%.1f", weeklyGoal))").font(.caption).foregroundColor(Theme.textMuted)
                                Slider(value: $weeklyGoal, in: 0.5...2.0, step: 0.1)
                            }
                        }
                        .padding()
                        .background(Theme.cardBg)
                        .cornerRadius(15)
                        
                        ResultsView()
                    }
                    .padding()
                }
            }
            .navigationTitle("Planner Showcase")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct ResultsView: View {
    var body: some View {
        VStack(spacing: 15) {
            Text("Calculation Results").font(.title3).bold().foregroundColor(Theme.accent)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Text("Detailed calculation logic removed for public version")
                .font(.caption)
                .foregroundColor(Theme.textMuted)
                .padding()
            
            HStack(spacing: 15) {
                ResultCard(title: "BMI", value: "--")
                ResultCard(title: "Maintenance", value: "-- kcal")
            }
            
            HStack(spacing: 15) {
                ResultCard(title: "Daily Target", value: "-- kcal", highlight: true)
                ResultCard(title: "Protein", value: "--g")
            }
        }
        .padding()
        .background(Theme.cardBg)
        .cornerRadius(15)
    }
}

struct ResultCard: View {
    let title: String
    let value: String
    var highlight: Bool = false
    
    var body: some View {
        VStack {
            Text(title).font(.caption).foregroundColor(Theme.textMuted)
            Text(value)
                .font(.headline)
                .foregroundColor(highlight ? Theme.accent : Theme.text)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.black.opacity(0.3))
        .cornerRadius(10)
    }
}
