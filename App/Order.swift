import Foundation

struct Order: Equatable {
    enum Drink: String, CaseIterable {
        case flatWhite = "Flat white"
        case latte = "Latte"
        case espresso = "Espresso"
    }

    enum Milk: String, CaseIterable {
        case regular = "Whole milk"
        case oat = "Oat milk"
        case soy = "Soy milk"
    }

    let name: String
    let drink: Drink
    let milk: Milk?

    var summary: String {
        guard let milk = milk else { return drink.rawValue }
        return "\(drink.rawValue) · \(milk.rawValue)"
    }

    init?(name: String, drink: Drink, milk: Milk) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        self.name = trimmed
        self.drink = drink
        self.milk = drink == .espresso ? nil : milk
    }

    static let samples = [
        Order(name: "Maya", drink: .flatWhite, milk: .oat),
        Order(name: "Leo", drink: .espresso, milk: .regular),
        Order(name: "Nina", drink: .latte, milk: .soy),
        Order(name: "Sam", drink: .latte, milk: .regular)
    ].compactMap { $0 }
}
