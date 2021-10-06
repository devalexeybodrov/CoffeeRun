import UIKit

protocol OrderEditorDelegate: AnyObject {
    func editor(_ editor: OrderEditor, didSave order: Order)
}

final class OrderEditor: UIViewController {
    // MARK: - Properties

    weak var delegate: OrderEditorDelegate?
    var order: Order?
    var row: Int?

    private let nameField = UITextField()
    private let drinks = UISegmentedControl(items: Order.Drink.allCases.map(\.rawValue))
    private let milks = UISegmentedControl(items: Order.Milk.allCases.map(\.rawValue))

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = order == nil ? "New drink" : "Edit drink"
        navigationItem.largeTitleDisplayMode = .never
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .save, target: self, action: #selector(save)
        )
        view.backgroundColor = .systemGroupedBackground
        nameField.placeholder = "Name"
        nameField.borderStyle = .roundedRect
        nameField.autocapitalizationType = .words
        nameField.text = order?.name
        nameField.addTarget(self, action: #selector(updateForm), for: .editingChanged)
        drinks.selectedSegmentIndex = Order.Drink.allCases.firstIndex(of: order?.drink ?? .latte) ?? 0
        milks.selectedSegmentIndex = Order.Milk.allCases.firstIndex(of: order?.milk ?? .regular) ?? 0
        drinks.addTarget(self, action: #selector(updateForm), for: .valueChanged)
        let stack = UIStackView(arrangedSubviews: [nameField, drinks, milks])
        stack.axis = .vertical
        stack.spacing = 18
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor)
        ])
        updateForm()
    }

    // MARK: - Actions

    @objc private func updateForm() {
        milks.isHidden = Order.Drink.allCases[drinks.selectedSegmentIndex] == .espresso
        let name = nameField.text ?? ""
        navigationItem.rightBarButtonItem?.isEnabled = !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    @objc private func save() {
        guard let order = Order(
            name: nameField.text ?? "",
            drink: Order.Drink.allCases[drinks.selectedSegmentIndex],
            milk: Order.Milk.allCases[milks.selectedSegmentIndex]
        ) else { return }
        delegate?.editor(self, didSave: order)
    }
}
