/// asc decodes screenshot set lists itself: the SDK's enum of display types throws on one it
/// doesn't list (e.g. `APP_IPHONE_DUO`), which fails the whole list. Here the type stays a string.
struct ScreenshotSetsDocument: Decodable {
    struct Resource: Decodable {
        struct Attributes: Decodable {
            let screenshotDisplayType: String?
        }
        struct Relationships: Decodable {
            struct Screenshots: Decodable {
                struct Identifier: Decodable {
                    let id: String
                }
                let data: [Identifier]?
            }
            let appScreenshots: Screenshots?
        }
        let id: String
        let attributes: Attributes?
        let relationships: Relationships?
    }
    let data: [Resource]
}
