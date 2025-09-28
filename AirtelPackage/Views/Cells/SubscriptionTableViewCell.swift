import UIKit

class SubscriptionTableViewCell: UITableViewCell {
    
    private let packageNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textColor = UIColor.primaryText
        return label
    }()
    
    private let customerNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.textColor = UIColor.secondaryText
        return label
    }()
    
    private let statusLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .semibold)
        label.textAlignment = .center
        label.roundAllCorners(radius: 8)
        return label
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = UIColor.tertiaryText
        return label
    }()
    
    private let actionButton: UIButton = {
        let button = UIButton(type: .system)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        button.roundAllCorners(radius: 6)
        button.isHidden = true
        return button
    }()
    
    private var actionHandler: (() -> Void)?
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        selectionStyle = .none
        
        contentView.addSubview(packageNameLabel)
        contentView.addSubview(customerNameLabel)
        contentView.addSubview(statusLabel)
        contentView.addSubview(dateLabel)
        contentView.addSubview(actionButton)
        
        packageNameLabel.translatesAutoresizingMaskIntoConstraints = false
        customerNameLabel.translatesAutoresizingMaskIntoConstraints = false
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        actionButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            packageNameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            packageNameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            packageNameLabel.trailingAnchor.constraint(equalTo: statusLabel.leadingAnchor, constant: -8),
            
            statusLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            statusLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            statusLabel.widthAnchor.constraint(equalToConstant: 80),
            statusLabel.heightAnchor.constraint(equalToConstant: 24),
            
            customerNameLabel.topAnchor.constraint(equalTo: packageNameLabel.bottomAnchor, constant: 4),
            customerNameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            customerNameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            dateLabel.topAnchor.constraint(equalTo: customerNameLabel.bottomAnchor, constant: 4),
            dateLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            dateLabel.trailingAnchor.constraint(equalTo: actionButton.leadingAnchor, constant: -8),
            
            actionButton.centerYAnchor.constraint(equalTo: dateLabel.centerYAnchor),
            actionButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            actionButton.widthAnchor.constraint(equalToConstant: 80),
            actionButton.heightAnchor.constraint(equalToConstant: 32),
            
            contentView.bottomAnchor.constraint(greaterThanOrEqualTo: dateLabel.bottomAnchor, constant: 12)
        ])
        
        actionButton.addTarget(self, action: #selector(actionButtonTapped), for: .touchUpInside)
    }
    
    func configure(with subscription: Subscription) {
        packageNameLabel.text = subscription.pack?.name ?? "Unknown Package"
        customerNameLabel.text = "Customer: \(subscription.customer?.name ?? "Unknown")"
        
        let status = SubscriptionStatus(rawValue: subscription.status) ?? .requested
        statusLabel.text = status.displayName
        statusLabel.backgroundColor = status.color.withAlphaComponent(0.2)
        statusLabel.textColor = status.color
        
        if let requestedAt = subscription.requestedAt {
            dateLabel.text = "Requested: \(formatDate(requestedAt))"
        }
        
        // Show action button based on status
        switch status {
        case .requested:
            actionButton.isHidden = false
            actionButton.setTitle("Approve", for: .normal)
            actionButton.backgroundColor = UIColor.systemGreen
            actionButton.setTitleColor(.white, for: .normal)
        case .approved:
            actionButton.isHidden = false
            actionButton.setTitle("Assign", for: .normal)
            actionButton.backgroundColor = UIColor.systemBlue
            actionButton.setTitleColor(.white, for: .normal)
        default:
            actionButton.isHidden = true
        }
    }
    
    func setActionHandler(_ handler: @escaping () -> Void) {
        actionHandler = handler
    }
    
    @objc private func actionButtonTapped() {
        actionHandler?()
    }
    
    private func formatDate(_ dateString: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSS'Z'"
        
        if let date = formatter.date(from: dateString) {
            let displayFormatter = DateFormatter()
            displayFormatter.dateStyle = .short
            displayFormatter.timeStyle = .short
            return displayFormatter.string(from: date)
        }
        
        return dateString
    }
}
