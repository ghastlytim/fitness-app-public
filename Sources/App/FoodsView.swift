import SwiftUI

struct FoodsView: View {
    @EnvironmentObject var session: UserSession
    var isSelectionMode: Bool = false
    @Environment(\.presentationMode) var presentationMode
    
    @State private var searchText = ""
    @State private var selectedCategory = "All"
    @State private var selectedMeal = "Snacks"
    @FocusState private var isSearchFocused: Bool
    
    @State private var showingScanner = false
    @State private var scannedCode: String? = nil
    @State private var scannedFood: Food? = nil
    @State private var isLoadingScanner = false
    @State private var scannerError: String? = nil
    
    let categories = ["All", "proteins", "dairy", "carbs", "vegetables", "fruits", "healthy_fats", "snacks", "unhealthy"]
    let meals = ["Breakfast", "Lunch", "Dinner", "Snacks"]
    
    var filteredFoods: [Food] {
        // Implementation hidden in public version
        return []
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.bg.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    if isSelectionMode {
                        VStack(spacing: 10) {
                            Text("Select Meal Time").font(.caption).foregroundColor(Theme.textMuted)
                            Picker("Meal", selection: $selectedMeal) {
                                ForEach(meals, id: \.self) { meal in
                                    Text(meal).tag(meal)
                                }
                            }
                            .pickerStyle(.segmented)
                            .padding(.horizontal)
                        }
                        .padding(.vertical, 10)
                        .background(Theme.cardBg)
                    }
                    
                    HStack {
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(Theme.textMuted)
                            TextField("Search food or brand...", text: $searchText)
                                .foregroundColor(Theme.text)
                                .focused($isSearchFocused)
                        }
                        .padding()
                        .background(Theme.cardBg)
                        .cornerRadius(12)
                        
                        Button(action: { showingScanner = true }) {
                            Image(systemName: "barcode.viewfinder")
                                .font(.title2)
                                .foregroundColor(.black)
                                .padding(12)
                                .background(Theme.accent)
                                .cornerRadius(12)
                        }
                    }
                    .padding()
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(categories, id: \.self) { category in
                                Button(action: { selectedCategory = category }) {
                                    Text(category.replacingOccurrences(of: "_", with: " ").capitalized)
                                        .font(.subheadline)
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 8)
                                        .background(selectedCategory == category ? Theme.accent : Theme.cardBg)
                                        .foregroundColor(selectedCategory == category ? .black : Theme.text)
                                        .cornerRadius(20)
                                }
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom)
                    }
                    
                    Spacer()
                    Text("Database logic removed for public version").foregroundColor(Theme.textMuted)
                    Spacer()
                }
            }
            .navigationTitle(isSelectionMode ? "Add Food" : "Food Database")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    if isSelectionMode {
                        Button("Cancel") { presentationMode.wrappedValue.dismiss() }
                            .foregroundColor(Theme.accent)
                    }
                }
            }
            .sheet(isPresented: $showingScanner) {
                Text("Scanner UI removed in public version")
            }
        }
    }
    
    private func fetchScannedFood(code: String) {
        // Implementation hidden in public version
    }
}

struct ScannedFoodDetailView: View {
    let food: Food
    let onAdd: () -> Void
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        Text("Scanned Food Detail View Placeholder")
    }
}

struct NutritionItem: View {
    let label: String
    let value: String
    let unit: String
    
    var body: some View {
        VStack(spacing: 4) {
            Text(value).bold()
            Text(label).font(.caption2)
        }
    }
}

struct MacroLabel: View {
    let label: String
    let value: String
    var isSugar: Bool = false
    var body: some View {
        Text("\(label): \(value)")
    }
}
