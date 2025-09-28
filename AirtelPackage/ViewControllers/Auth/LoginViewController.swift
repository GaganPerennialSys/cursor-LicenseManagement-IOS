import UIKit

class LoginViewController: UIViewController {
    
    // MARK: - UI Elements
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "antenna.radiowaves.left.and.right")
        imageView.tintColor = UIColor.airtelRed
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Airtel Package"
        label.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        label.textColor = UIColor.primaryText
        label.textAlignment = .center
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Package Management System"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = UIColor.secondaryText
        label.textAlignment = .center
        return label
    }()
    
    private let userTypeSegmentedControl: UISegmentedControl = {
        let control = UISegmentedControl(items: ["Admin", "Customer"])
        control.selectedSegmentIndex = 1 // Default to Customer
        control.backgroundColor = UIColor.tertiaryBackground
        control.selectedSegmentTintColor = UIColor.airtelRed
        control.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
        return control
    }()
    
    private let emailTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Email"
        textField.borderStyle = .roundedRect
        textField.keyboardType = .emailAddress
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no
        return textField
    }()
    
    private let passwordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Password"
        textField.borderStyle = .roundedRect
        textField.isSecureTextEntry = true
        return textField
    }()
    
    private let nameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Full Name"
        textField.borderStyle = .roundedRect
        textField.autocapitalizationType = .words
        textField.isHidden = true
        return textField
    }()
    
    private let phoneTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Phone Number"
        textField.borderStyle = .roundedRect
        textField.keyboardType = .phonePad
        textField.isHidden = true
        return textField
    }()
    
    private let loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Sign In", for: .normal)
        button.backgroundColor = UIColor.airtelRed
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        button.roundAllCorners(radius: 8)
        return button
    }()
    
    private let toggleModeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Don't have an account? Sign Up", for: .normal)
        button.setTitleColor(UIColor.airtelRed, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        return button
    }()
    
    private let loadingIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .medium)
        indicator.hidesWhenStopped = true
        return indicator
    }()
    
    // MARK: - Properties
    
    private var isSignupMode = false
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupActions()
        setupKeyboardObservers()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    // MARK: - Setup Methods
    
    private func setupUI() {
        view.backgroundColor = UIColor.primaryBackground
        
        // Add subviews
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(logoImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(subtitleLabel)
        contentView.addSubview(userTypeSegmentedControl)
        contentView.addSubview(emailTextField)
        contentView.addSubview(passwordTextField)
        contentView.addSubview(nameTextField)
        contentView.addSubview(phoneTextField)
        contentView.addSubview(loginButton)
        contentView.addSubview(toggleModeButton)
        contentView.addSubview(loadingIndicator)
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        userTypeSegmentedControl.translatesAutoresizingMaskIntoConstraints = false
        emailTextField.translatesAutoresizingMaskIntoConstraints = false
        passwordTextField.translatesAutoresizingMaskIntoConstraints = false
        nameTextField.translatesAutoresizingMaskIntoConstraints = false
        phoneTextField.translatesAutoresizingMaskIntoConstraints = false
        loginButton.translatesAutoresizingMaskIntoConstraints = false
        toggleModeButton.translatesAutoresizingMaskIntoConstraints = false
        loadingIndicator.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            // ScrollView
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            // ContentView
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            // Logo
            logoImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 60),
            logoImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 80),
            logoImageView.heightAnchor.constraint(equalToConstant: 80),
            
            // Title
            titleLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            
            // Subtitle
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            subtitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            subtitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            
            // User Type Segmented Control
            userTypeSegmentedControl.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 40),
            userTypeSegmentedControl.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            userTypeSegmentedControl.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            userTypeSegmentedControl.heightAnchor.constraint(equalToConstant: 44),
            
            // Email TextField
            emailTextField.topAnchor.constraint(equalTo: userTypeSegmentedControl.bottomAnchor, constant: 30),
            emailTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            emailTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            emailTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // Password TextField
            passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 16),
            passwordTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            passwordTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            passwordTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // Name TextField
            nameTextField.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 16),
            nameTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            nameTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            nameTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // Phone TextField
            phoneTextField.topAnchor.constraint(equalTo: nameTextField.bottomAnchor, constant: 16),
            phoneTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            phoneTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            phoneTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // Login Button
            loginButton.topAnchor.constraint(equalTo: phoneTextField.bottomAnchor, constant: 30),
            loginButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            loginButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            loginButton.heightAnchor.constraint(equalToConstant: 50),
            
            // Toggle Mode Button
            toggleModeButton.topAnchor.constraint(equalTo: loginButton.bottomAnchor, constant: 20),
            toggleModeButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            toggleModeButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30),
            
            // Loading Indicator
            loadingIndicator.centerXAnchor.constraint(equalTo: loginButton.centerXAnchor),
            loadingIndicator.centerYAnchor.constraint(equalTo: loginButton.centerYAnchor)
        ])
    }
    
    private func setupActions() {
        loginButton.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
        toggleModeButton.addTarget(self, action: #selector(toggleModeButtonTapped), for: .touchUpInside)
        userTypeSegmentedControl.addTarget(self, action: #selector(userTypeChanged), for: .valueChanged)
    }
    
    private func setupKeyboardObservers() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }
    
    // MARK: - Actions
    
    @objc private func loginButtonTapped() {
        guard validateInputs() else { return }
        
        setLoading(true)
        
        if isSignupMode {
            performSignup()
        } else {
            performLogin()
        }
    }
    
    @objc private func toggleModeButtonTapped() {
        isSignupMode.toggle()
        updateUI()
    }
    
    @objc private func userTypeChanged() {
        // Hide signup fields when admin is selected
        if userTypeSegmentedControl.selectedSegmentIndex == 0 && isSignupMode {
            toggleModeButtonTapped()
        }
    }
    
    // MARK: - Keyboard Handling
    
    @objc private func keyboardWillShow(_ notification: Notification) {
        guard let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        
        let keyboardHeight = keyboardFrame.height
        scrollView.contentInset.bottom = keyboardHeight
        scrollView.scrollIndicatorInsets.bottom = keyboardHeight
    }
    
    @objc private func keyboardWillHide(_ notification: Notification) {
        scrollView.contentInset.bottom = 0
        scrollView.scrollIndicatorInsets.bottom = 0
    }
    
    // MARK: - Helper Methods
    
    private func updateUI() {
        let isAdmin = userTypeSegmentedControl.selectedSegmentIndex == 0
        
        if isSignupMode && !isAdmin {
            // Show signup mode for customers
            nameTextField.isHidden = false
            phoneTextField.isHidden = false
            userTypeSegmentedControl.isHidden = true
            loginButton.setTitle("Sign Up", for: .normal)
            toggleModeButton.setTitle("Already have an account? Sign In", for: .normal)
        } else {
            // Show login mode
            nameTextField.isHidden = true
            phoneTextField.isHidden = true
            userTypeSegmentedControl.isHidden = false
            loginButton.setTitle("Sign In", for: .normal)
            toggleModeButton.setTitle("Don't have an account? Sign Up", for: .normal)
            isSignupMode = false
        }
        
        // Hide signup option for admin
        toggleModeButton.isHidden = isAdmin
        
        view.layoutIfNeeded()
    }
    
    private func validateInputs() -> Bool {
        guard let email = emailTextField.text, !email.isEmpty,
              let password = passwordTextField.text, !password.isEmpty else {
            showAlert(title: "Error", message: "Please fill in all required fields")
            return false
        }
        
        if isSignupMode {
            guard let name = nameTextField.text, !name.isEmpty,
                  let phone = phoneTextField.text, !phone.isEmpty else {
                showAlert(title: "Error", message: "Please fill in all required fields")
                return false
            }
        }
        
        return true
    }
    
    private func performLogin() {
        guard let email = emailTextField.text,
              let password = passwordTextField.text else { return }
        
        let userType = userTypeSegmentedControl.selectedSegmentIndex == 0 ? "admin" : "customer"
        
        AuthManager.shared.login(email: email, password: password, userType: userType) { [weak self] result in
            self?.setLoading(false)
            
            switch result {
            case .success:
                self?.navigateToMainApp()
                
            case .failure(let error):
                self?.showAlert(title: "Login Failed", message: error.localizedDescription)
            }
        }
    }
    
    private func performSignup() {
        guard let email = emailTextField.text,
              let password = passwordTextField.text,
              let name = nameTextField.text,
              let phone = phoneTextField.text else { return }
        
        AuthManager.shared.signup(email: email, password: password, name: name, phone: phone) { [weak self] result in
            self?.setLoading(false)
            
            switch result {
            case .success:
                self?.navigateToMainApp()
                
            case .failure(let error):
                self?.showAlert(title: "Signup Failed", message: error.localizedDescription)
            }
        }
    }
    
    private func navigateToMainApp() {
        if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
            sceneDelegate.showMainApp()
        }
    }
    
    private func setLoading(_ loading: Bool) {
        loginButton.isEnabled = !loading
        loginButton.setTitle(loading ? "" : (isSignupMode ? "Sign Up" : "Sign In"), for: .normal)
        
        if loading {
            loadingIndicator.startAnimating()
        } else {
            loadingIndicator.stopAnimating()
        }
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
