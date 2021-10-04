import UIKit

final class OrderListController: UITableViewController {
    private(set) var orders = Order.samples

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Coffee Run"
        tableView.tableFooterView = UIView()
    }

    override func tableView(_: UITableView, numberOfRowsInSection _: Int) -> Int {
        orders.count
    }

    override func tableView(_: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        let order = orders[indexPath.row]
        cell.textLabel?.text = order.name
        cell.detailTextLabel?.text = order.summary
        return cell
    }
}
