import Foundation

enum AppConfig {
    // Înlocuiește placeholder-ul în proiectul tău local. Nu publica cheia în Git.
    static let geminiAPIKey = "YOUR_GEMINI_API_KEY"
    static let geminiModel = "gemini-2.5-flash"
    static let usesMockScanner = geminiAPIKey == "YOUR_GEMINI_API_KEY"
}
