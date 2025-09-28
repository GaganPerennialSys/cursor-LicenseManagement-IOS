import UIKit

class CustomerManagementViewController: UIViewController {
    
    private let tableView = UITableView()
    private var customers: [Customer] = []
    private let refreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
        loadCustomers()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor.primaryBackground
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(CustomerTableViewCell.self, forCellReuseIdentifier: "CustomerCell")
        tableView.refreshControl = refreshControl
        refreshControl.addTarget(self, action: #selector(refreshData), for: .valueChanged)
        
        view.addSubview(tableView)
        tableView.pinToSafeArea()
    }
    
    private func setupNavigationBar() {
        title = "Customers"
    }
    
    @objc private func refreshData() {
        loadCustomers()
    }
    
    private func loadCustomers() {
        NetworkManager.shared.paginatedRequest(
            endpoint: "/api/v1/admin/customers",
            responseType: Customer.self
        ) { [weak self] result in
            self?.refreshControl.endRefreshing()
            
            switch result {
            case .success(let customers):
                self?.customers = customers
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

extension CustomerManagementViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return customers.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CustomerCell", for: indexPath) as! CustomerTableViewCell
        cell.configure(with: customers[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
}
