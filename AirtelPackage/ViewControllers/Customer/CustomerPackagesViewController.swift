import UIKit

class CustomerPackagesViewController: UIViewController {
    
    private let tableView = UITableView()
    private var packages: [Package] = []
    private let refreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
        loadPackages()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor.primaryBackground
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(PackageTableViewCell.self, forCellReuseIdentifier: "PackageCell")
        tableView.refreshControl = refreshControl
        refreshControl.addTarget(self, action: #selector(refreshData), for: .valueChanged)
        
        view.addSubview(tableView)
        tableView.pinToSafeArea()
    }
    
    private func setupNavigationBar() {
        title = "Available Packages"
    }
    
    @objc private func refreshData() {
        loadPackages()
    }
    
    private func loadPackages() {
        NetworkManager.shared.paginatedRequest(
            endpoint: "/api/v1/admin/packages",
            responseType: Package.self
        ) { [weak self] result in
            self?.refreshControl.endRefreshing()
            
            switch result {
            case .success(let packages):
                self?.packages = packages
                self?.tableView.reloadData()
            case .failure(let error):
                self?.showAlert(title: "Error", message: error.localizedDescription)
            }
        }
    }
    
    private func requestSubscription(for package: Package) {
        let request = SubscriptionRequest(packSKU: package.sku)
        
        guard let requestData = try? JSONEncoder().encode(request) else { return }
        
        NetworkManager.shared.request(
            endpoint: "/api/v1/customer/subscription/request",
            method: .POST,
            body: requestData,
            responseType: Subscription.self
        ) { [weak self] result in
            switch result {
            case .success:
                self?.showAlert(title: "Success", message: "Subscription request submitted successfully!")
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

extension CustomerPackagesViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return packages.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PackageCell", for: indexPath) as! PackageTableViewCell
        cell.configure(with: packages[indexPath.row], showRequestButton: true) { [weak self] package in
            self?.requestSubscription(for: package)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
}
