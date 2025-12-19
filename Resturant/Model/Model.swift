import Foundation

struct Appetizer: Codable, Identifiable, Sendable, Hashable {
    let id: Int
    let name: String
    let description: String
    let price: Double
    let imageURL: String
    let calories: Int
    let protein: Int
    let carbs: Int
}

struct AppetizerResponse: Codable, Sendable {
    let request: [Appetizer]
}


