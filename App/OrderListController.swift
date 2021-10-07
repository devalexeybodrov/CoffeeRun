import UIKit

final class OrderListController: UITableViewController {
    private(set) var orders = Order.samples

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addOrder)
        )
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
        if orders.isEmpty {
            return "Tap + to add a drink"
        }
        return orders.count == 1 ? "1 drink" : "\(orders.count) drinks"
    }

    override func tableView(_: UITableView, numberOfRowsInSection _: Int) -> Int {
        orders.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: OrderCell.identifier, for: indexPath)
        (cell as? OrderCell)?.show(orders[indexPath.row])
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        showEditor(at: indexPath.row)
    }

    override func tableView(
        _ tableView: UITableView,
        commit editingStyle: UITableViewCell.EditingStyle,
        forRowAt indexPath: IndexPath
    ) {
        guard editingStyle == .delete, orders.indices.contains(indexPath.row) else { return }
        orders.remove(at: indexPath.row)
        tableView.reloadSections(IndexSet(integer: 0), with: .automatic)
    }

    @objc private func addOrder() {
        showEditor(at: nil)
    }

    private func showEditor(at row: Int?) {
        let editor = OrderEditor()
        editor.delegate = self
        editor.row = row
        editor.order = row.map { orders[$0] }
        navigationController?.pushViewController(editor, animated: true)
    }
}

extension OrderListController: OrderEditorDelegate {
    func editor(_ editor: OrderEditor, didSave order: Order) {
        if let row = editor.row {
            guard orders.indices.contains(row) else { return }
            orders[row] = order
        } else {
            orders.append(order)
        }
        tableView.reloadData()
        navigationController?.popViewController(animated: true)
    }
}
