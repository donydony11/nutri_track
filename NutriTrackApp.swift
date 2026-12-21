import SwiftUI
import SwiftData

@main
struct NutriTrackApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([MealEntry.self, FoodItem.self, Ingredient.self, DailyGoal.self])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do { return try ModelContainer(for: schema, configurations: [configuration]) }
        catch { fatalError("Nu s-a putut crea containerul SwiftData: \(error)") }
    }()

    var body: some Scene {
        WindowGroup { RootTabView() }
            .modelContainer(sharedModelContainer)
    }
}
