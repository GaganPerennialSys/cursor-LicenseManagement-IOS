import UIKit

class CustomerProfileViewController: UIViewController {
    
    private let tableView = UITableView(frame: .zero, style: .grouped)
    private var customer: Customer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
        loadProfile()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor.primaryBackground
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        
        view.addSubview(tableView)
        tableView.pinToSafeArea()
    }
    
    private func setupNavigationBar() {
        title = "Profile"
        
        let editButton = UIBarButtonItem(
            title: "Edit",
            style: .plain,
            target: self,
            action: #selector(editTapped)
        )
        navigationItem.rightBarButtonItem = editButton
    }
    
    @objc private func editTapped() {
        let alert = UIAlertController(title: "Edit Profile", message: "Feature coming soon", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    private func loadProfile() {
        NetworkManager.shared.request(
            endpoint: "/api/v1/customer/profile",
            responseType: Customer.self
        ) { [weak self] result in
            switch result {
            case .success(let customer):
                self?.customer = customer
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

extension CustomerProfileViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        
        switch indexPath.row {
        case 0:
            cell.textLabel?.text = "Name"
            cell.detailTextLabel?.text = customer?.name ?? "Loading..."
        case 1:
            cell.textLabel?.text = "Phone"
            cell.detailTextLabel?.text = customer?.phone ?? "Loading..."
        case 2:
            cell.textLabel?.text = "Address"
            cell.detailTextLabel?.text = customer?.address ?? "Not provided"
        default:
            break
        }
        
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return "Personal Information"
    }
}
