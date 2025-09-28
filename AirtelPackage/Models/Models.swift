import Foundation
import UIKit

// MARK: - User Models
struct User: Codable {
    let id: Int
    let email: String
    let role: String
    let createdAt: String
    let updatedAt: String
    
    enum CodingKeys: String, CodingKey {
        case id, email, role
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

struct Customer: Codable {
    let id: Int
    let userID: Int
    let name: String
    let phone: String
    let address: String?
    let createdAt: String
    let updatedAt: String
    
    enum CodingKeys: String, CodingKey {
        case id, name, phone, address
        case userID = "user_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

// MARK: - Package Models
struct Package: Codable {
    let id: Int
    let name: String
    let description: String
    let sku: String
    let price: Double
    let validityMonths: Int
    let createdAt: String
    let updatedAt: String
    
    enum CodingKeys: String, CodingKey {
        case id, name, description, sku, price
        case validityMonths = "validity_months"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

// MARK: - Subscription Models
struct Subscription: Codable {
    let id: Int
    let customerID: Int
    let packID: Int
    let status: String
    let requestedAt: String?
    let approvedAt: String?
    let assignedAt: String?
    let expiresAt: String?
    let deactivatedAt: String?
    let createdAt: String
    let updatedAt: String
    let customer: Customer?
    let pack: Package?
    
    enum CodingKeys: String, CodingKey {
        case id, status, customer, pack
        case customerID = "customer_id"
        case packID = "pack_id"
        case requestedAt = "requested_at"
        case approvedAt = "approved_at"
        case assignedAt = "assigned_at"
        case expiresAt = "expires_at"
        case deactivatedAt = "deactivated_at"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

// MARK: - Request/Response Models
struct LoginRequest: Codable {
    let email: String
    let password: String
}

struct LoginResponse: Codable {
    let token: String
    let user: User
}

struct SignupRequest: Codable {
    let email: String
    let password: String
    let name: String
    let phone: String
}

struct PackageRequest: Codable {
    let name: String
    let description: String
    let sku: String
    let price: Double
    let validityMonths: Int
    
    enum CodingKeys: String, CodingKey {
        case name, description, sku, price
        case validityMonths = "validity_months"
    }
}

struct SubscriptionRequest: Codable {
    let packSKU: String
    
    enum CodingKeys: String, CodingKey {
        case packSKU = "pack_sku"
    }
}

struct ProfileUpdateRequest: Codable {
    let name: String
    let phone: String
    let address: String
}

struct APIResponse<T: Codable>: Codable {
    let success: Bool
    let data: T?
    let error: String?
}

struct PaginatedResponse<T: Codable>: Codable {
    let success: Bool
    let data: [T]
    let pagination: Pagination?
    let error: String?
}

struct Pagination: Codable {
    let page: Int
    let limit: Int
    let total: Int
    let totalPages: Int
    
    enum CodingKeys: String, CodingKey {
        case page, limit, total
        case totalPages = "total_pages"
    }
}

// MARK: - Error Models
struct APIError: Error, Codable {
    let error: String
    let success: Bool
    
    var localizedDescription: String {
        return error
    }
}

// MARK: - Dashboard Models
struct DashboardStats: Codable {
    let totalPackages: Int
    let totalCustomers: Int
    let activeSubscriptions: Int
    let pendingRequests: Int
    
    enum CodingKeys: String, CodingKey {
        case totalPackages = "total_packages"
        case totalCustomers = "total_customers"
        case activeSubscriptions = "active_subscriptions"
        case pendingRequests = "pending_requests"
    }
}

// MARK: - Subscription Status Enum
enum SubscriptionStatus: String, CaseIterable {
    case requested = "requested"
    case approved = "approved"
    case active = "active"
    case inactive = "inactive"
    case expired = "expired"
    
    var displayName: String {
        switch self {
        case .requested:
            return "Requested"
        case .approved:
            return "Approved"
        case .active:
            return "Active"
        case .inactive:
            return "Inactive"
        case .expired:
            return "Expired"
        }
    }
    
    var color: UIColor {
        switch self {
        case .requested:
            return UIColor.systemOrange
        case .approved:
            return UIColor.systemBlue
        case .active:
            return UIColor.systemGreen
        case .inactive:
            return UIColor.systemRed
        case .expired:
            return UIColor.systemGray
        }
    }
}

// MARK: - User Role Enum
enum UserRole: String, CaseIterable {
    case admin = "admin"
    case customer = "customer"
    
    var displayName: String {
        switch self {
        case .admin:
            return "Admin"
        case .customer:
            return "Customer"
        }
    }
}
