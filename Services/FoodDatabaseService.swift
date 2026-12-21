import Foundation

struct FoodTemplate: Identifiable { let id = UUID(); let name: String; let category: String; let ingredients: [IngredientDraft] }
struct IngredientDraft { let name: String; let quantity: Double; let unit: String; let calories: Double; let protein: Double; let carbs: Double; let fat: Double }

final class FoodDatabaseService {
    static let shared = FoodDatabaseService()
    let foods: [FoodTemplate] = [
        FoodTemplate(name: "Pizza Margherita", category: "Prânz / Cină", ingredients: [
            .init(name: "Aluat pizza", quantity: 180, unit: "g", calories: 270, protein: 8, carbs: 52, fat: 4),
            .init(name: "Sos de roșii", quantity: 80, unit: "g", calories: 35, protein: 1.5, carbs: 6, fat: 0.3),
            .init(name: "Mozzarella", quantity: 100, unit: "g", calories: 280, protein: 22, carbs: 3, fat: 20),
            .init(name: "Busuioc", quantity: 5, unit: "g", calories: 23, protein: 3.2, carbs: 2.7, fat: 0.6)
        ]),
        FoodTemplate(name: "Shaorma de pui", category: "Prânz / Cină", ingredients: [
            .init(name: "Lipie", quantity: 90, unit: "g", calories: 275, protein: 9, carbs: 55, fat: 2),
            .init(name: "Piept de pui", quantity: 140, unit: "g", calories: 165, protein: 31, carbs: 0, fat: 3.6),
            .init(name: "Cartofi prăjiți", quantity: 80, unit: "g", calories: 312, protein: 3.4, carbs: 41, fat: 15),
            .init(name: "Sos de usturoi", quantity: 45, unit: "g", calories: 450, protein: 2, carbs: 5, fat: 45),
            .init(name: "Salată", quantity: 80, unit: "g", calories: 20, protein: 1, carbs: 4, fat: 0.2)
        ]),
        FoodTemplate(name: "Piept de pui cu orez", category: "Prânz / Cină", ingredients: [
            .init(name: "Piept de pui gătit", quantity: 160, unit: "g", calories: 165, protein: 31, carbs: 0, fat: 3.6),
            .init(name: "Orez gătit", quantity: 180, unit: "g", calories: 130, protein: 2.7, carbs: 28, fat: 0.3),
            .init(name: "Broccoli", quantity: 100, unit: "g", calories: 34, protein: 2.8, carbs: 7, fat: 0.4),
            .init(name: "Ulei de măsline", quantity: 8, unit: "g", calories: 884, protein: 0, carbs: 0, fat: 100)
        ]),
        FoodTemplate(name: "Omletă", category: "Mic dejun", ingredients: [
            .init(name: "Ouă", quantity: 150, unit: "g", calories: 143, protein: 12.6, carbs: 0.7, fat: 9.5),
            .init(name: "Brânză telemea", quantity: 35, unit: "g", calories: 265, protein: 14, carbs: 4, fat: 21),
            .init(name: "Roșii", quantity: 100, unit: "g", calories: 18, protein: 0.9, carbs: 3.9, fat: 0.2)
        ])
    ]
    func search(_ query: String) -> [FoodTemplate] { query.isEmpty ? foods : foods.filter { $0.name.localizedCaseInsensitiveContains(query) } }
}
