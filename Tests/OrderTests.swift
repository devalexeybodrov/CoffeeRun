@testable import CoffeeRun
import XCTest

final class OrderTests: XCTestCase {
    func testBlankNamesAreRejected() {
        XCTAssertNil(Order(name: " \n", drink: .latte, milk: .soy))
    }

    func testNameIsTrimmedBeforeShowingItInTheList() {
        let order = Order(name: " Jess  ", drink: .latte, milk: .oat)
        XCTAssertEqual(order?.name, "Jess")
        XCTAssertEqual(order?.summary, "Latte · Oat milk")
    }

    func testEspressoIgnoresThePreviousMilkChoice() throws {
        let order = try XCTUnwrap(Order(name: "Mia", drink: .espresso, milk: .oat))
        XCTAssertNil(order.milk)
        XCTAssertEqual(order.summary, "Espresso")
    }
}
