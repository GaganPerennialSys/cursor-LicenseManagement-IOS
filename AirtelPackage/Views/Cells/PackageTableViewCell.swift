import UIKit

class PackageTableViewCell: UITableViewCell {
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textColor = UIColor.primaryText
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.textColor = UIColor.secondaryText
        label.numberOfLines = 2
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = UIColor.airtelRed
        label.textAlignment = .right
        return label
    }()
    
    private let validityLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        label.textColor = UIColor.systemBlue
        label.textAlignment = .center
        label.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.1)
        label.roundAllCorners(radius: 8)
        return label
    }()
    
    private let requestButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Request", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor.airtelRed
        button.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        button.roundAllCorners(radius: 6)
        button.isHidden = true
        return button
    }()
    
    private var requestAction: ((Package) -> Void)?
    private var package: Package?
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        selectionStyle = .none
        
        contentView.addSubview(nameLabel)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(priceLabel)
        contentView.addSubview(validityLabel)
        contentView.addSubview(requestButton)
        
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        priceLabel.translatesAutoresizingMaskIntoConstraints = false
        validityLabel.translatesAutoresizingMaskIntoConstraints = false
        requestButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            nameLabel.trailingAnchor.constraint(equalTo: priceLabel.leadingAnchor, constant: -8),
            
            priceLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            priceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            priceLabel.widthAnchor.constraint(equalToConstant: 80),
            
            descriptionLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            validityLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 8),
            validityLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            validityLabel.widthAnchor.constraint(equalToConstant: 100),
            validityLabel.heightAnchor.constraint(equalToConstant: 24),
            
            requestButton.centerYAnchor.constraint(equalTo: validityLabel.centerYAnchor),
            requestButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            requestButton.widthAnchor.constraint(equalToConstant: 80),
            requestButton.heightAnchor.constraint(equalToConstant: 32),
            
            contentView.bottomAnchor.constraint(greaterThanOrEqualTo: validityLabel.bottomAnchor, constant: 12)
        ])
        
        requestButton.addTarget(self, action: #selector(requestButtonTapped), for: .touchUpInside)
    }
    
    func configure(with package: Package, showRequestButton: Bool = false, requestAction: ((Package) -> Void)? = nil) {
        self.package = package
        self.requestAction = requestAction
        
        nameLabel.text = package.name
        descriptionLabel.text = package.description
        priceLabel.text = "$\(String(format: "%.2f", package.price))"
        validityLabel.text = "\(package.validityMonths) months"
        
        requestButton.isHidden = !showRequestButton
    }
    
    @objc private func requestButtonTapped() {
        guard let package = package else { return }
        requestAction?(package)
    }
}
