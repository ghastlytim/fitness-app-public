import Foundation

struct Food: Identifiable, Codable, Equatable {
    var id = UUID()
    let name: String
    let brand: String
    let serving: String
    let calories: Int
    let protein: Double
    let carbs: Double
    let fat: Double
    let sugar: Double?
    let notes: String?
    let category: String
    
    init(id: UUID = UUID(), name: String, brand: String, serving: String, calories: Int, protein: Double, carbs: Double, fat: Double, sugar: Double? = nil, notes: String? = nil, category: String) {
        self.id = id
        self.name = name
        self.brand = brand
        self.serving = serving
        self.calories = calories
        self.protein = protein
        self.carbs = carbs
        self.fat = fat
        self.sugar = sugar
        self.notes = notes
        self.category = category
    }
    
    enum CodingKeys: String, CodingKey {
        case id, name, brand, serving, calories, protein, carbs, fat, sugar, notes, category
    }
}

struct WeightEntry: Identifiable, Codable {
    let id: UUID
    let date: Date
    let weight: Double
    
    init(id: UUID = UUID(), date: Date = Date(), weight: Double) {
        self.id = id
        self.date = date
        self.weight = weight
    }
}

struct LogEntry: Identifiable, Codable {
    let id: UUID
    let food: Food
    let date: Date
    let mealType: String
    
    init(id: UUID = UUID(), food: Food, date: Date = Date(), mealType: String) {
        self.id = id
        self.food = food
        self.date = date
        self.mealType = mealType
    }
}

struct Exercise: Identifiable, Codable, Equatable {
    var id = UUID()
    var name: String
    var sets: Int
    var reps: String
    var weight: Double?
}

struct WorkoutPlan: Identifiable, Codable, Equatable {
    var id = UUID()
    var name: String
    var exercises: [Exercise]
    var notes: String?
}

struct WorkoutSchedule: Codable {
    var dayWorkouts: [Int: UUID?]
    
    static var `default`: WorkoutSchedule {
        WorkoutSchedule(dayWorkouts: [1: nil, 2: nil, 3: nil, 4: nil, 5: nil, 6: nil, 7: nil])
    }
}

struct UserProfile: Codable {
    var name: String
    var age: Int
    var ageCategory: AgeCategory
    var gender: Gender
    var heightFt: Int
    var heightIn: Int
    var currentWeight: Double
    var targetWeight: Double
    var activityLevel: ActivityLevel
    var weeklyGoal: Double
    var weightHistory: [WeightEntry]
    var bedtime: Date?
    var wakeTime: Date?
    
    static var `default`: UserProfile {
        UserProfile(
            name: "User",
            age: 15,
            ageCategory: .teen,
            gender: .male,
            heightFt: 6,
            heightIn: 0,
            currentWeight: 200,
            targetWeight: 180,
            activityLevel: .moderate,
            weeklyGoal: 0.5,
            weightHistory: [WeightEntry(weight: 200)],
            bedtime: Calendar.current.date(bySettingHour: 22, minute: 0, second: 0, of: Date()),
            wakeTime: Calendar.current.date(bySettingHour: 7, minute: 0, second: 0, of: Date())
        )
    }
}

enum AgeCategory: String, Codable, CaseIterable {
    case teen = "Teen (13-17)"
    case adult = "Adult (18+)"
}

enum Gender: String, Codable, CaseIterable {
    case male = "Male"
    case female = "Female"
}

enum ActivityLevel: String, Codable, CaseIterable {
    case sedentary = "Sedentary (desk job)"
    case light = "Light (1-2x/week)"
    case moderate = "Moderate (3x/week)"
    case active = "Active (daily)"
    case veryActive = "Very Active (athlete)"
    
    var multiplier: Double {
        // Calculation logic removed in public version
        return 1.0
    }
}

struct StepEntry: Identifiable, Codable {
    let id: UUID
    let date: Date
    var count: Int
    
    init(id: UUID = UUID(), date: Date = Date(), count: Int) {
        self.id = id
        self.date = date
        self.count = count
    }
}
