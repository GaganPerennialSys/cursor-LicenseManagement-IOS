import UIKit

class AdminDashboardViewController: UIViewController {
    
    // MARK: - UI Elements
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let statsStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    private let packagesCard = StatCardView(title: "Total Packages", value: "0", icon: "cube.box.fill", color: UIColor.systemBlue)
    private let customersCard = StatCardView(title: "Total Customers", value: "0", icon: "person.2.fill", color: UIColor.systemGreen)
    private let activeSubscriptionsCard = StatCardView(title: "Active Subscriptions", value: "0", icon: "checkmark.circle.fill", color: UIColor.systemOrange)
    private let pendingRequestsCard = StatCardView(title: "Pending Requests", value: "0", icon: "clock.fill", color: UIColor.airtelRed)
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
        loadDashboardData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadDashboardData()
    }
    
    // MARK: - Setup Methods
    
    private func setupUI() {
        view.backgroundColor = UIColor.primaryBackground
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(statsStackView)
        
        let topRow = UIStackView(arrangedSubviews: [packagesCard, customersCard])
        topRow.axis = .horizontal
        topRow.spacing = 16
        topRow.distribution = .fillEqually
        
        let bottomRow = UIStackView(arrangedSubviews: [activeSubscriptionsCard, pendingRequestsCard])
        bottomRow.axis = .horizontal
        bottomRow.spacing = 16
        bottomRow.distribution = .fillEqually
        
        statsStackView.addArrangedSubview(topRow)
        statsStackView.addArrangedSubview(bottomRow)
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        statsStackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            statsStackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            statsStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            statsStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            statsStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
            statsStackView.heightAnchor.constraint(equalToConstant: 280)
        ])
    }
    
    private func setupNavigationBar() {
        title = "Admin Dashboard"
        
        let logoutButton = UIBarButtonItem(
            title: "Logout",
            style: .plain,
            target: self,
            action: #selector(logoutTapped)
        )
        navigationItem.rightBarButtonItem = logoutButton
    }
    
    // MARK: - Actions
    
    @objc private func logoutTapped() {
        let alert = UIAlertController(title: "Logout", message: "Are you sure you want to logout?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Logout", style: .destructive) { _ in
            AuthManager.shared.logout()
        })
        
        present(alert, animated: true)
    }
    
    // MARK: - Data Loading
    
    private func loadDashboardData() {
        loadPackagesCount()
        loadCustomersCount()
        loadSubscriptionsData()
    }
    
    private func loadPackagesCount() {
        NetworkManager.shared.paginatedRequest(
            endpoint: "/api/v1/admin/packages",
            responseType: Package.self
        ) { [weak self] result in
            switch result {
            case .success(let packages):
                self?.packagesCard.updateValue("\(packages.count)")
            case .failure:
                self?.packagesCard.updateValue("0")
            }
        }
    }
    
    private func loadCustomersCount() {
        NetworkManager.shared.paginatedRequest(
            endpoint: "/api/v1/admin/customers",
            responseType: Customer.self
        ) { [weak self] result in
            switch result {
            case .success(let customers):
                self?.customersCard.updateValue("\(customers.count)")
            case .failure:
                self?.customersCard.updateValue("0")
            }
        }
    }
    
    private func loadSubscriptionsData() {
        NetworkManager.shared.paginatedRequest(
            endpoint: "/api/v1/admin/subscriptions",
            responseType: Subscription.self
        ) { [weak self] result in
            switch result {
            case .success(let subscriptions):
                let activeCount = subscriptions.filter { $0.status == "active" }.count
                let pendingCount = subscriptions.filter { $0.status == "requested" }.count
                
                self?.activeSubscriptionsCard.updateValue("\(activeCount)")
                self?.pendingRequestsCard.updateValue("\(pendingCount)")
                
            case .failure:
                self?.activeSubscriptionsCard.updateValue("0")
                self?.pendingRequestsCard.updateValue("0")
            }
        }
    }
}

// MARK: - StatCardView

class StatCardView: UIView {
    
    private let iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let valueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        label.textAlignment = .center
        return label
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        label.textColor = UIColor.secondaryText
        label.textAlignment = .center
        label.numberOfLines = 2
        return label
    }()
    
    init(title: String, value: String, icon: String, color: UIColor) {
        super.init(frame: .zero)
        
        titleLabel.text = title
        valueLabel.text = value
        iconImageView.image = UIImage(systemName: icon)
        iconImageView.tintColor = color
        
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        backgroundColor = UIColor.secondaryBackground
        roundAllCorners(radius: 12)
        addShadow()
        
        addSubview(iconImageView)
        addSubview(valueLabel)
        addSubview(titleLabel)
        
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            iconImageView.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            iconImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 30),
            iconImageView.heightAnchor.constraint(equalToConstant: 30),
            
            valueLabel.topAnchor.constraint(equalTo: iconImageView.bottomAnchor, constant: 12),
            valueLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            valueLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),
            
            titleLabel.topAnchor.constraint(equalTo: valueLabel.bottomAnchor, constant: 8),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),
            titleLabel.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -16)
        ])
    }
    
    func updateValue(_ value: String) {
        valueLabel.text = value
    }
}
