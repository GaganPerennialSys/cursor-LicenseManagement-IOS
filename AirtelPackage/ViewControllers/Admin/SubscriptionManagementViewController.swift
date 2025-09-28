import UIKit

class SubscriptionManagementViewController: UIViewController {
    
    private let tableView = UITableView()
    private var subscriptions: [Subscription] = []
    private let refreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
        loadSubscriptions()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor.primaryBackground
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(SubscriptionTableViewCell.self, forCellReuseIdentifier: "SubscriptionCell")
        tableView.refreshControl = refreshControl
        refreshControl.addTarget(self, action: #selector(refreshData), for: .valueChanged)
        
        view.addSubview(tableView)
        tableView.pinToSafeArea()
    }
    
    private func setupNavigationBar() {
        title = "Subscriptions"
    }
    
    @objc private func refreshData() {
        loadSubscriptions()
    }
    
    private func loadSubscriptions() {
        NetworkManager.shared.paginatedRequest(
            endpoint: "/api/v1/admin/subscriptions",
            responseType: Subscription.self
        ) { [weak self] result in
            self?.refreshControl.endRefreshing()
            
            switch result {
            case .success(let subscriptions):
                self?.subscriptions = subscriptions
                self?.tableView.reloadData()
            case .failure(let error):
                self?.showAlert(title: "Error", message: error.localizedDescription)
            }
        }
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension SubscriptionManagementViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return subscriptions.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SubscriptionCell", for: indexPath) as! SubscriptionTableViewCell
        cell.configure(with: subscriptions[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
}
