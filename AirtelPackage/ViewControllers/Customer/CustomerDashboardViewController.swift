import UIKit

class CustomerDashboardViewController: UIViewController {
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let welcomeLabel: UILabel = {
        let label = UILabel()
        label.text = "Welcome Back!"
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textColor = UIColor.primaryText
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Manage your Airtel packages and subscriptions"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = UIColor.secondaryText
        label.numberOfLines = 0
        return label
    }()
    
    private let currentSubscriptionCard = SubscriptionCardView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
        loadCurrentSubscription()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadCurrentSubscription()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor.primaryBackground
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(welcomeLabel)
        contentView.addSubview(subtitleLabel)
        contentView.addSubview(currentSubscriptionCard)
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        welcomeLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        currentSubscriptionCard.translatesAutoresizingMaskIntoConstraints = false
        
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
            
            welcomeLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            welcomeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            welcomeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            subtitleLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 8),
            subtitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            subtitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            currentSubscriptionCard.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 24),
            currentSubscriptionCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            currentSubscriptionCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            currentSubscriptionCard.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
            currentSubscriptionCard.heightAnchor.constraint(equalToConstant: 200)
        ])
    }
    
    private func setupNavigationBar() {
        title = "Dashboard"
        
        let logoutButton = UIBarButtonItem(
            title: "Logout",
            style: .plain,
            target: self,
            action: #selector(logoutTapped)
        )
        navigationItem.rightBarButtonItem = logoutButton
    }
    
    @objc private func logoutTapped() {
        let alert = UIAlertController(title: "Logout", message: "Are you sure you want to logout?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Logout", style: .destructive) { _ in
            AuthManager.shared.logout()
        })
        
        present(alert, animated: true)
    }
    
    private func loadCurrentSubscription() {
        NetworkManager.shared.request(
            endpoint: "/api/v1/customer/subscription",
            responseType: Subscription.self
        ) { [weak self] result in
            switch result {
            case .success(let subscription):
                self?.currentSubscriptionCard.configure(with: subscription)
            case .failure:
                self?.currentSubscriptionCard.showNoSubscription()
            }
        }
    }
}

// MARK: - SubscriptionCardView

class SubscriptionCardView: UIView {
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Current Subscription"
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textColor = UIColor.primaryText
        return label
    }()
    
    private let packageNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = UIColor.primaryText
        return label
    }()
    
    private let statusLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        label.textAlignment = .center
        label.roundAllCorners(radius: 8)
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        label.textColor = UIColor.secondaryText
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        backgroundColor = UIColor.secondaryBackground
        roundAllCorners(radius: 12)
        addShadow()
        
        addSubview(titleLabel)
        addSubview(packageNameLabel)
        addSubview(statusLabel)
        addSubview(priceLabel)
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        packageNameLabel.translatesAutoresizingMaskIntoConstraints = false
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        priceLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            packageNameLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            packageNameLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            packageNameLabel.trailingAnchor.constraint(equalTo: statusLabel.leadingAnchor, constant: -8),
            
            statusLabel.centerYAnchor.constraint(equalTo: packageNameLabel.centerYAnchor),
            statusLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            statusLabel.widthAnchor.constraint(equalToConstant: 80),
            statusLabel.heightAnchor.constraint(equalToConstant: 28),
            
            priceLabel.topAnchor.constraint(equalTo: packageNameLabel.bottomAnchor, constant: 8),
            priceLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            priceLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
        ])
    }
    
    func configure(with subscription: Subscription) {
        packageNameLabel.text = subscription.pack?.name ?? "Unknown Package"
        
        if let price = subscription.pack?.price {
            priceLabel.text = "$\(String(format: "%.2f", price))/month"
        }
        
        let status = SubscriptionStatus(rawValue: subscription.status) ?? .requested
        statusLabel.text = status.displayName
        statusLabel.backgroundColor = status.color.withAlphaComponent(0.2)
        statusLabel.textColor = status.color
    }
    
    func showNoSubscription() {
        packageNameLabel.text = "No Active Subscription"
        priceLabel.text = "Browse our packages to get started"
        statusLabel.text = "None"
        statusLabel.backgroundColor = UIColor.systemGray.withAlphaComponent(0.2)
        statusLabel.textColor = UIColor.systemGray
    }
}
