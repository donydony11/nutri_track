import Foundation
import SwiftData

@Model final class Ingredient {
    var id: UUID
    var name: String
    var quantity: Double
    var unit: String
    var caloriesPer100: Double
    var proteinPer100: Double
    var carbsPer100: Double
    var fatPer100: Double
    var isIncluded: Bool

    init(name: String, quantity: Double, unit: String = "g", caloriesPer100: Double, proteinPer100: Double, carbsPer100: Double, fatPer100: Double, isIncluded: Bool = true) {
        self.id = UUID(); self.name = name; self.quantity = quantity; self.unit = unit
        self.caloriesPer100 = caloriesPer100; self.proteinPer100 = proteinPer100
        self.carbsPer100 = carbsPer100; self.fatPer100 = fatPer100; self.isIncluded = isIncluded
    }

    var calories: Double { isIncluded ? caloriesPer100 * quantity / 100 : 0 }
    var protein: Double { isIncluded ? proteinPer100 * quantity / 100 : 0 }
    var carbs: Double { isIncluded ? carbsPer100 * quantity / 100 : 0 }
    var fat: Double { isIncluded ? fatPer100 * quantity / 100 : 0 }
}

@Model final class FoodItem {
    var id: UUID
    var name: String
    var category: String
    var ingredients: [Ingredient]
    init(name: String, category: String, ingredients: [Ingredient] = []) { self.id = UUID(); self.name = name; self.category = category; self.ingredients = ingredients }
}

@Model final class MealEntry {
    var id: UUID
    var name: String
    var mealType: String
    var date: Date
    var calories: Double
    var protein: Double
    var carbs: Double
    var fat: Double
    var ingredientSummary: String
    init(name: String, mealType: String, date: Date = .now, calories: Double, protein: Double, carbs: Double, fat: Double, ingredientSummary: String = "") {
        self.id = UUID(); self.name = name; self.mealType = mealType; self.date = date
        self.calories = calories; self.protein = protein; self.carbs = carbs; self.fat = fat; self.ingredientSummary = ingredientSummary
    }
}

@Model final class DailyGoal {
    var id: UUID
    var calories: Double
    var protein: Double
    var carbs: Double
    var fat: Double
    init(calories: Double = 2200, protein: Double = 150, carbs: Double = 250, fat: Double = 70) { self.id = UUID(); self.calories = calories; self.protein = protein; self.carbs = carbs; self.fat = fat }
}

struct NutritionTotals { var calories = 0.0; var protein = 0.0; var carbs = 0.0; var fat = 0.0 }
