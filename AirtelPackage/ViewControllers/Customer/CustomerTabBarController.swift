import UIKit

class CustomerTabBarController: UITabBarController {
    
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
        let dashboardVC = CustomerDashboardViewController()
        let dashboardNav = UINavigationController(rootViewController: dashboardVC)
        dashboardNav.tabBarItem = UITabBarItem(
            title: "Dashboard",
            image: UIImage(systemName: "house"),
            selectedImage: UIImage(systemName: "house.fill")
        )
        
        let packagesVC = CustomerPackagesViewController()
        let packagesNav = UINavigationController(rootViewController: packagesVC)
        packagesNav.tabBarItem = UITabBarItem(
            title: "Packages",
            image: UIImage(systemName: "cube.box"),
            selectedImage: UIImage(systemName: "cube.box.fill")
        )
        
        let subscriptionVC = CustomerSubscriptionViewController()
        let subscriptionNav = UINavigationController(rootViewController: subscriptionVC)
        subscriptionNav.tabBarItem = UITabBarItem(
            title: "My Subscription",
            image: UIImage(systemName: "checkmark.circle"),
            selectedImage: UIImage(systemName: "checkmark.circle.fill")
        )
        
        let profileVC = CustomerProfileViewController()
        let profileNav = UINavigationController(rootViewController: profileVC)
        profileNav.tabBarItem = UITabBarItem(
            title: "Profile",
            image: UIImage(systemName: "person"),
            selectedImage: UIImage(systemName: "person.fill")
        )
        
        viewControllers = [dashboardNav, packagesNav, subscriptionNav, profileNav]
    }
}
