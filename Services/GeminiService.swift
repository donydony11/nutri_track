import Foundation

struct GeminiScanResult: Codable { let dishName: String; let servingGrams: Double; let ingredients: [GeminiIngredient]; let totals: GeminiTotals }
struct GeminiIngredient: Codable { let name: String; let grams: Double; let calories: Double; let protein: Double; let carbs: Double; let fat: Double }
struct GeminiTotals: Codable { let calories: Double; let protein: Double; let carbs: Double; let fat: Double }

enum GeminiError: LocalizedError { case missingKey, invalidResponse, network(Error), api(String)
    var errorDescription: String? { switch self { case .missingKey: "Cheia Gemini nu este configurată."; case .invalidResponse: "Răspunsul AI nu a putut fi interpretat."; case .network(let e): "Eroare de rețea: \(e.localizedDescription)"; case .api(let s): s } }
}

final class GeminiService {
    func analyze(imageData: Data) async throws -> GeminiScanResult {
        if AppConfig.usesMockScanner { try await Task.sleep(for: .milliseconds(900)); return Self.mockResult }
        guard let key = AppConfig.geminiAPIKey.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed), let url = URL(string: "https://generativelanguage.googleapis.com/v1beta/models/\(AppConfig.geminiModel):generateContent?key=\(key)") else { throw GeminiError.missingKey }
        let prompt = "Analizează imaginea unei mese. Returnează STRICT JSON fără markdown, cu schema: {\"dishName\":string,\"servingGrams\":number,\"ingredients\":[{\"name\":string,\"grams\":number,\"calories\":number,\"protein\":number,\"carbs\":number,\"fat\":number}],\"totals\":{\"calories\":number,\"protein\":number,\"carbs\":number,\"fat\":number}}. Estimează realist valorile pentru porția din imagine."
        let body: [String: Any] = ["contents": [["parts": [["text": prompt], ["inline_data": ["mime_type": "image/jpeg", "data": imageData.base64EncodedString()]]]]], "generationConfig": ["responseMimeType": "application/json"]]
        var request = URLRequest(url: url); request.httpMethod = "POST"; request.setValue("application/json", forHTTPHeaderField: "Content-Type"); request.httpBody = try JSONSerialization.data(withJSONObject: body)
        do { let (data, response) = try await URLSession.shared.data(for: request); guard let http = response as? HTTPURLResponse, 200..<300 ~= http.statusCode else { throw GeminiError.api("Gemini a returnat o eroare. Verifică cheia API.") }; return try parse(data) } catch let e as GeminiError { throw e } catch { throw GeminiError.network(error) }
    }
    private func parse(_ data: Data) throws -> GeminiScanResult { guard let root = try JSONSerialization.jsonObject(with: data) as? [String: Any], let candidates = root["candidates"] as? [[String: Any]], let content = candidates.first?["content"] as? [String: Any], let parts = content["parts"] as? [[String: Any]], let text = parts.first?["text"] as? String, let json = text.data(using: .utf8) else { throw GeminiError.invalidResponse }; return try JSONDecoder().decode(GeminiScanResult.self, from: json) }
    static let mockResult = GeminiScanResult(dishName: "Pizza Margherita", servingGrams: 365, ingredients: [GeminiIngredient(name: "Aluat pizza", grams: 180, calories: 486, protein: 14.4, carbs: 93.6, fat: 7.2), GeminiIngredient(name: "Mozzarella", grams: 100, calories: 280, protein: 22, carbs: 3, fat: 20), GeminiIngredient(name: "Sos de roșii", grams: 80, calories: 28, protein: 1.2, carbs: 4.8, fat: 0.2)], totals: GeminiTotals(calories: 794, protein: 37.6, carbs: 101.4, fat: 27.4))
}
