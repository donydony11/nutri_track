import Foundation
import SwiftData

@MainActor final class AppViewModel: ObservableObject {
    @Published var selectedDate = Date.now
    @Published var showAddSheet = false
    func totals(for entries: [MealEntry]) -> NutritionTotals { entries.reduce(into: NutritionTotals()) { r, e in r.calories += e.calories; r.protein += e.protein; r.carbs += e.carbs; r.fat += e.fat } }
}
