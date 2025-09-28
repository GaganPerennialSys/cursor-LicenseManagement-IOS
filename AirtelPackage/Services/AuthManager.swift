import Foundation
import UIKit

class AuthManager {
    static let shared = AuthManager()
    
    private let userDefaults = UserDefaults.standard
    private let tokenKey = "auth_token"
    private let userKey = "current_user"
    
    private init() {}
    
    // MARK: - Properties
    
    var token: String? {
        get {
            return userDefaults.string(forKey: tokenKey)
        }
        set {
            if let token = newValue {
                userDefaults.set(token, forKey: tokenKey)
            } else {
                userDefaults.removeObject(forKey: tokenKey)
            }
        }
    }
    
    var currentUser: User? {
        get {
            guard let userData = userDefaults.data(forKey: userKey) else { return nil }
            return try? JSONDecoder().decode(User.self, from: userData)
        }
        set {
            if let user = newValue {
                let userData = try? JSONEncoder().encode(user)
                userDefaults.set(userData, forKey: userKey)
            } else {
                userDefaults.removeObject(forKey: userKey)
            }
        }
    }
    
    var isLoggedIn: Bool {
        return token != nil && currentUser != nil
    }
    
    var isAdmin: Bool {
        return currentUser?.role == "admin"
    }
    
    var isCustomer: Bool {
        return currentUser?.role == "customer"
    }
    
    // MARK: - Authentication Methods
    
    func login(email: String, password: String, userType: String, completion: @escaping (Result<User, Error>) -> Void) {
        let endpoint = userType == "admin" ? "/api/admin/login" : "/api/customer/login"
        let loginRequest = LoginRequest(email: email, password: password)
        
        guard let requestData = try? JSONEncoder().encode(loginRequest) else {
            completion(.failure(NetworkError.decodingError))
            return
        }
        
        NetworkManager.shared.request(
            endpoint: endpoint,
            method: .POST,
            body: requestData,
            responseType: LoginResponse.self
        ) { [weak self] result in
            switch result {
            case .success(let loginResponse):
                self?.token = loginResponse.token
                self?.currentUser = loginResponse.user
                completion(.success(loginResponse.user))
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func signup(email: String, password: String, name: String, phone: String, completion: @escaping (Result<User, Error>) -> Void) {
        let signupRequest = SignupRequest(email: email, password: password, name: name, phone: phone)
        
        guard let requestData = try? JSONEncoder().encode(signupRequest) else {
            completion(.failure(NetworkError.decodingError))
            return
        }
        
        NetworkManager.shared.request(
            endpoint: "/api/customer/signup",
            method: .POST,
            body: requestData,
            responseType: LoginResponse.self
        ) { [weak self] result in
            switch result {
            case .success(let loginResponse):
                self?.token = loginResponse.token
                self?.currentUser = loginResponse.user
                completion(.success(loginResponse.user))
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func logout() {
        token = nil
        currentUser = nil
        
        // Navigate to login screen
        if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
            sceneDelegate.showLogin()
        }
    }
    
    // MARK: - Token Validation
    
    func validateToken(completion: @escaping (Bool) -> Void) {
        guard let _ = token else {
            completion(false)
            return
        }
        
        // Try to fetch user profile to validate token
        NetworkManager.shared.request(
            endpoint: "/api/v1/customer/profile",
            method: .GET,
            responseType: Customer.self
        ) { result in
            switch result {
            case .success:
                completion(true)
            case .failure:
                completion(false)
            }
        }
    }
}
