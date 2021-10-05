import UIKit

final class OrderCell: UITableViewCell {
    static let identifier = "OrderCell"

    private let initials = UILabel()
    private let nameLabel = UILabel()
    private let detailLabel = UILabel()

    // MARK: - Initialization

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        initials.font = .systemFont(ofSize: 21, weight: .bold)
        initials.textAlignment = .center
        initials.layer.cornerRadius = 22
        initials.clipsToBounds = true

        nameLabel.font = .preferredFont(forTextStyle: .headline)
        detailLabel.font = .preferredFont(forTextStyle: .subheadline)
        detailLabel.textColor = .secondaryLabel
        let labels = [nameLabel, detailLabel]
        for label in labels {
            label.numberOfLines = 0
            label.adjustsFontForContentSizeCategory = true
        }
        let text = UIStackView(arrangedSubviews: labels)
        text.axis = .vertical
        text.spacing = 4
        let row = UIStackView(arrangedSubviews: [initials, text])
        row.spacing = 14
        row.alignment = .center
        row.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(row)
        NSLayoutConstraint.activate([
            initials.widthAnchor.constraint(equalToConstant: 44),
            initials.heightAnchor.constraint(equalToConstant: 44),
            row.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            row.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            row.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 18),
            row.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8)
        ])
        isAccessibilityElement = true
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        nil
    }

    func show(_ order: Order) {
        let color: UIColor
        switch order.drink {
        case .latte: color = .systemTeal
        case .flatWhite: color = .systemOrange
        case .espresso: color = .systemBrown
        }
        initials.backgroundColor = color.withAlphaComponent(0.2)
        initials.text = order.name.prefix(1).uppercased()
        nameLabel.text = order.name
        detailLabel.text = order.summary
        accessibilityLabel = order.name + ", " + order.summary
    }
}
