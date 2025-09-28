import UIKit

class AdminTabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabBar()
        setupViewControllers()
    }
    
    private func setupTabBar() {
        tabBar.backgroundColor = UIColor.primaryBackground
        tabBar.tintColor = UIColor.airtelRed
        tabBar.unselectedItemTintColor = UIColor.secondaryText
    }
    
    private func setupViewControllers() {
        let dashboardVC = AdminDashboardViewController()
        let dashboardNav = UINavigationController(rootViewController: dashboardVC)
        dashboardNav.tabBarItem = UITabBarItem(
            title: "Dashboard",
            image: UIImage(systemName: "chart.bar"),
            selectedImage: UIImage(systemName: "chart.bar.fill")
        )
        
        let packagesVC = PackageManagementViewController()
        let packagesNav = UINavigationController(rootViewController: packagesVC)
        packagesNav.tabBarItem = UITabBarItem(
            title: "Packages",
            image: UIImage(systemName: "cube.box"),
            selectedImage: UIImage(systemName: "cube.box.fill")
        )
        
        let customersVC = CustomerManagementViewController()
        let customersNav = UINavigationController(rootViewController: customersVC)
        customersNav.tabBarItem = UITabBarItem(
            title: "Customers",
            image: UIImage(systemName: "person.2"),
            selectedImage: UIImage(systemName: "person.2.fill")
        )
        
        let subscriptionsVC = SubscriptionManagementViewController()
        let subscriptionsNav = UINavigationController(rootViewController: subscriptionsVC)
        subscriptionsNav.tabBarItem = UITabBarItem(
            title: "Subscriptions",
            image: UIImage(systemName: "list.bullet.rectangle"),
            selectedImage: UIImage(systemName: "list.bullet.rectangle.fill")
        )
        
        viewControllers = [dashboardNav, packagesNav, customersNav, subscriptionsNav]
    }
}
