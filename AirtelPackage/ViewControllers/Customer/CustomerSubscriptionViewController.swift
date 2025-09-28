import UIKit

class CustomerSubscriptionViewController: UIViewController {
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let subscriptionCard = SubscriptionCardView()
    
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
        contentView.addSubview(subscriptionCard)
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        subscriptionCard.translatesAutoresizingMaskIntoConstraints = false
        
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
            
            subscriptionCard.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            subscriptionCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            subscriptionCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            subscriptionCard.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
            subscriptionCard.heightAnchor.constraint(equalToConstant: 300)
        ])
    }
    
    private func setupNavigationBar() {
        title = "My Subscription"
    }
    
    private func loadCurrentSubscription() {
        NetworkManager.shared.request(
            endpoint: "/api/v1/customer/subscription",
            responseType: Subscription.self
        ) { [weak self] result in
            switch result {
            case .success(let subscription):
                self?.subscriptionCard.configure(with: subscription)
            case .failure:
                self?.subscriptionCard.showNoSubscription()
            }
        }
    }
}
