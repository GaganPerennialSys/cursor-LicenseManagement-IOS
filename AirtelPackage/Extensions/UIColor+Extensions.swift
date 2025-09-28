import UIKit

extension UIColor {
    
    // MARK: - Airtel Brand Colors
    
    static let airtelRed = UIColor(red: 230/255, green: 0/255, blue: 0/255, alpha: 1.0)
    static let airtelDarkRed = UIColor(red: 200/255, green: 0/255, blue: 0/255, alpha: 1.0)
    static let airtelLightRed = UIColor(red: 255/255, green: 230/255, blue: 230/255, alpha: 1.0)
    
    // MARK: - UI Colors
    
    static let primaryBackground = UIColor.systemBackground
    static let secondaryBackground = UIColor.secondarySystemBackground
    static let tertiaryBackground = UIColor.tertiarySystemBackground
    
    static let primaryText = UIColor.label
    static let secondaryText = UIColor.secondaryLabel
    static let tertiaryText = UIColor.tertiaryLabel
    
    static let separator = UIColor.separator
    static let border = UIColor.systemGray4
    
    // MARK: - Status Colors
    
    static let success = UIColor.systemGreen
    static let warning = UIColor.systemOrange
    static let error = UIColor.systemRed
    static let info = UIColor.systemBlue
    
    // MARK: - Convenience Initializers
    
    convenience init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        
        self.init(
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            alpha: Double(a) / 255
        )
    }
    
    // MARK: - Dynamic Colors
    
    static func dynamicColor(light: UIColor, dark: UIColor) -> UIColor {
        return UIColor { traitCollection in
            return traitCollection.userInterfaceStyle == .dark ? dark : light
        }
    }
}
