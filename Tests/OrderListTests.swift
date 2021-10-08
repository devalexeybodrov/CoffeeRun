@testable import CoffeeRun
import XCTest

final class OrderListTests: XCTestCase {
    func testSavingAnEditDoesNotAddAnotherDrink() throws {
        let list = OrderListController()
        list.loadViewIfNeeded()
        let editor = OrderEditor()
        editor.row = 1
        let changed = try XCTUnwrap(Order(name: "Leo", drink: .latte, milk: .oat))
        list.editor(editor, didSave: changed)
        var expected = Order.samples
        expected[1] = changed
        XCTAssertEqual(list.orders, expected)
    }

    func testNewDrinkCanBeRemoved() throws {
        let list = OrderListController()
        list.loadViewIfNeeded()
        let drink = try XCTUnwrap(Order(name: "Cam", drink: .latte, milk: .regular))
        list.editor(OrderEditor(), didSave: drink)
        XCTAssertEqual(list.orders, Order.samples + [drink])
        let last = IndexPath(row: Order.samples.count, section: 0)
        list.tableView(list.tableView, commit: .delete, forRowAt: last)
        XCTAssertEqual(list.orders, Order.samples)
    }

    func testBackingOutLeavesTheListAlone() throws {
        let list = OrderListController()
        let navigation = UINavigationController(rootViewController: list)
        list.loadViewIfNeeded()
        list.tableView(list.tableView, didSelectRowAt: IndexPath(row: 0, section: 0))
        let editor = try XCTUnwrap(navigation.topViewController as? OrderEditor)
        XCTAssertTrue(editor.delegate === list)
        XCTAssertEqual(editor.order, Order.samples.first)
        navigation.popViewController(animated: false)
        XCTAssertEqual(list.orders, Order.samples)
    }

    func testEditorDoesNotOwnTheList() {
        let editor = OrderEditor()
        autoreleasepool {
            let list = OrderListController()
            editor.delegate = list
        }
        XCTAssertNil(editor.delegate)
    }
}
