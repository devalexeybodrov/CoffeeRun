import UIKit

final class OrderListController: UITableViewController {
    private(set) var orders = Order.samples

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Coffee Run"
        navigationController?.view.tintColor = .systemBrown
        tableView.register(OrderCell.self, forCellReuseIdentifier: OrderCell.identifier)
        tableView.separatorInset.left = 84
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 80
        tableView.backgroundColor = UIColor { traits in
            traits.userInterfaceStyle == .dark ? .systemGroupedBackground :
                UIColor(red: 0.97, green: 0.95, blue: 0.92, alpha: 1)
        }
    }

    // MARK: - Table

    override func tableView(_: UITableView, titleForHeaderInSection _: Int) -> String? {
        orders.count == 1 ? "1 drink" : "\(orders.count) drinks"
    }

    override func tableView(_: UITableView, numberOfRowsInSection _: Int) -> Int {
        orders.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: OrderCell.identifier, for: indexPath)
        (cell as? OrderCell)?.show(orders[indexPath.row])
        return cell
    }
}
