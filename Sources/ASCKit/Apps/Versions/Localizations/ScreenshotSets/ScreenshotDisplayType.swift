/// The device a screenshot set is for, under App Store Connect's name.
///
/// A struct rather than an enum: App Store Connect sends names for new devices before asc
/// (or Apple's documentation) lists them, and a set must keep its real name.
public struct ScreenshotDisplayType: RawRepresentable, Sendable, Equatable, Hashable, CaseIterable, Codable {
    public let rawValue: String

    /// A display type asc knows; `nil` for any other name, so a typo is refused.
    public init?(rawValue: String) {
        guard let known = Self.allCases.first(where: { $0.rawValue == rawValue }) else { return nil }
        self = known
    }

    /// The name App Store Connect reported, known to asc or not.
    public init(reported name: String) {
        rawValue = name
    }

    // iPhone
    public static let iphone67 = ScreenshotDisplayType(reported: "APP_IPHONE_67")
    public static let iphone65 = ScreenshotDisplayType(reported: "APP_IPHONE_65")
    public static let iphone61 = ScreenshotDisplayType(reported: "APP_IPHONE_61")
    public static let iphone58 = ScreenshotDisplayType(reported: "APP_IPHONE_58")
    public static let iphone55 = ScreenshotDisplayType(reported: "APP_IPHONE_55")
    public static let iphone47 = ScreenshotDisplayType(reported: "APP_IPHONE_47")
    public static let iphone40 = ScreenshotDisplayType(reported: "APP_IPHONE_40")
    public static let iphone35 = ScreenshotDisplayType(reported: "APP_IPHONE_35")
    /// Sent by App Store Connect but missing from its documentation; upload to it through the asset library.
    public static let iphoneDuo = ScreenshotDisplayType(reported: "APP_IPHONE_DUO")
    // iPad
    public static let ipadPro3gen129 = ScreenshotDisplayType(reported: "APP_IPAD_PRO_3GEN_129")
    public static let ipadPro3gen11 = ScreenshotDisplayType(reported: "APP_IPAD_PRO_3GEN_11")
    public static let ipadPro129 = ScreenshotDisplayType(reported: "APP_IPAD_PRO_129")
    public static let iPad105 = ScreenshotDisplayType(reported: "APP_IPAD_105")
    public static let iPad97 = ScreenshotDisplayType(reported: "APP_IPAD_97")
    // Other platforms
    public static let desktop = ScreenshotDisplayType(reported: "APP_DESKTOP")
    public static let watchUltra = ScreenshotDisplayType(reported: "APP_WATCH_ULTRA")
    public static let watchSeries10 = ScreenshotDisplayType(reported: "APP_WATCH_SERIES_10")
    public static let watchSeries7 = ScreenshotDisplayType(reported: "APP_WATCH_SERIES_7")
    public static let watchSeries4 = ScreenshotDisplayType(reported: "APP_WATCH_SERIES_4")
    public static let watchSeries3 = ScreenshotDisplayType(reported: "APP_WATCH_SERIES_3")
    public static let appleTV = ScreenshotDisplayType(reported: "APP_APPLE_TV")
    public static let appleVisionPro = ScreenshotDisplayType(reported: "APP_APPLE_VISION_PRO")
    // iMessage
    public static let imessageIphone67 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPHONE_67")
    public static let imessageIphone65 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPHONE_65")
    public static let imessageIphone61 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPHONE_61")
    public static let imessageIphone58 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPHONE_58")
    public static let imessageIphone55 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPHONE_55")
    public static let imessageIphone47 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPHONE_47")
    public static let imessageIphone40 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPHONE_40")
    public static let imessageIpadPro3gen129 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPAD_PRO_3GEN_129")
    public static let imessageIpadPro3gen11 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPAD_PRO_3GEN_11")
    public static let imessageIpadPro129 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPAD_PRO_129")
    public static let imessageIPad105 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPAD_105")
    public static let imessageIPad97 = ScreenshotDisplayType(reported: "IMESSAGE_APP_IPAD_97")

    public static let allCases: [ScreenshotDisplayType] = [
        .iphone67, .iphone65, .iphone61, .iphone58, .iphone55, .iphone47, .iphone40, .iphone35,
        .iphoneDuo, .ipadPro3gen129, .ipadPro3gen11, .ipadPro129, .iPad105, .iPad97, .desktop,
        .watchUltra, .watchSeries10, .watchSeries7, .watchSeries4, .watchSeries3, .appleTV,
        .appleVisionPro, .imessageIphone67, .imessageIphone65, .imessageIphone61, .imessageIphone58,
        .imessageIphone55, .imessageIphone47, .imessageIphone40, .imessageIpadPro3gen129,
        .imessageIpadPro3gen11, .imessageIpadPro129, .imessageIPad105, .imessageIPad97,
    ]

    public enum DeviceCategory: String, Sendable, Equatable, CaseIterable {
        case iPhone, iPad, mac, watch, appleTV, appleVisionPro, iMessage

        public var displayName: String {
            switch self {
            case .iPhone: return "iPhone"
            case .iPad: return "iPad"
            case .mac: return "Mac"
            case .watch: return "Apple Watch"
            case .appleTV: return "Apple TV"
            case .appleVisionPro: return "Apple Vision Pro"
            case .iMessage: return "iMessage"
            }
        }
    }

    public var deviceCategory: DeviceCategory {
        if rawValue.hasPrefix("IMESSAGE_") { return .iMessage }
        if rawValue.contains("IPHONE") { return .iPhone }
        if rawValue.contains("IPAD") { return .iPad }
        if rawValue.contains("WATCH") { return .watch }
        if rawValue == "APP_APPLE_TV" { return .appleTV }
        if rawValue == "APP_APPLE_VISION_PRO" { return .appleVisionPro }
        if rawValue == "APP_DESKTOP" { return .mac }
        return .iPhone
    }

    public var displayName: String {
        switch self {
        case .iphone67: return "iPhone 6.7\""
        case .iphone65: return "iPhone 6.5\""
        case .iphone61: return "iPhone 6.1\""
        case .iphone58: return "iPhone 5.8\""
        case .iphone55: return "iPhone 5.5\""
        case .iphone47: return "iPhone 4.7\""
        case .iphone40: return "iPhone 4.0\""
        case .iphone35: return "iPhone 3.5\""
        case .iphoneDuo: return "iPhone Duo"
        case .ipadPro3gen129: return "iPad Pro 12.9\" (3rd gen)"
        case .ipadPro3gen11: return "iPad Pro 11\" (3rd gen)"
        case .ipadPro129: return "iPad Pro 12.9\""
        case .iPad105: return "iPad 10.5\""
        case .iPad97: return "iPad 9.7\""
        case .desktop: return "Mac"
        case .watchUltra: return "Apple Watch Ultra"
        case .watchSeries10: return "Apple Watch Series 10"
        case .watchSeries7: return "Apple Watch Series 7"
        case .watchSeries4: return "Apple Watch Series 4"
        case .watchSeries3: return "Apple Watch Series 3"
        case .appleTV: return "Apple TV"
        case .appleVisionPro: return "Apple Vision Pro"
        case .imessageIphone67: return "iMessage iPhone 6.7\""
        case .imessageIphone65: return "iMessage iPhone 6.5\""
        case .imessageIphone61: return "iMessage iPhone 6.1\""
        case .imessageIphone58: return "iMessage iPhone 5.8\""
        case .imessageIphone55: return "iMessage iPhone 5.5\""
        case .imessageIphone47: return "iMessage iPhone 4.7\""
        case .imessageIphone40: return "iMessage iPhone 4.0\""
        case .imessageIpadPro3gen129: return "iMessage iPad Pro 12.9\" (3rd gen)"
        case .imessageIpadPro3gen11: return "iMessage iPad Pro 11\" (3rd gen)"
        case .imessageIpadPro129: return "iMessage iPad Pro 12.9\""
        case .imessageIPad105: return "iMessage iPad 10.5\""
        case .imessageIPad97: return "iMessage iPad 9.7\""
        default: return rawValue
        }
    }
}
