import Foundation
import Testing
@testable import ASCKit

@Suite
struct AssetPlacementGroupTests {

    @Test func `should show the group with its device, sizes and limit`() throws {
        let group = MockRepositoryFactory.makeAssetPlacementGroup(
            id: "IPHONE_DYNAMIC_ISLAND_LARGE_PROFILE", placementType: .appScreenshot,
            platform: "IPHONE_APP_STORE", displayClass: "IPHONE_DYNAMIC_ISLAND_LARGE_DISPLAY",
            feature: "APP_STORE_VERSIONS", sizes: ["1290x2796", "2796x1290"], maxCount: 10
        )

        #expect(try Self.json(group) == #"{"displayClass":"IPHONE_DYNAMIC_ISLAND_LARGE_DISPLAY","feature":"APP_STORE_VERSIONS","id":"IPHONE_DYNAMIC_ISLAND_LARGE_PROFILE","maxCount":10,"placementType":"APP_SCREENSHOT","platform":"IPHONE_APP_STORE","sizes":["1290x2796","2796x1290"]}"#)
    }

    @Test func `should leave out feature and limit when no feature caps the group`() throws {
        let group = MockRepositoryFactory.makeAssetPlacementGroup(
            id: "MAC_PROFILE", placementType: .appScreenshot, platform: nil, displayClass: nil,
            feature: nil, sizes: [], maxCount: nil
        )

        #expect(try Self.json(group) == #"{"id":"MAC_PROFILE","placementType":"APP_SCREENSHOT","sizes":[]}"#)
    }

    @Test func `should show which sizes take images and which take videos`() throws {
        let group = AssetPlacementGroup(
            id: "DEFAULT_PROFILE", placementType: .productPageHeaderAsset, platform: nil, displayClass: nil,
            feature: "APP_STORE_VERSIONS", sizes: ["5244x2950", "3840x1646"], maxCount: 1,
            imageSizes: ["5244x2950", "3840x1646"], videoSizes: ["3840x1646"]
        )

        #expect(try Self.json(group) == #"{"feature":"APP_STORE_VERSIONS","id":"DEFAULT_PROFILE","imageSizes":["5244x2950","3840x1646"],"maxCount":1,"placementType":"PRODUCT_PAGE_HEADER_ASSET","sizes":["5244x2950","3840x1646"],"videoSizes":["3840x1646"]}"#)
    }

    @Test func `should offer placing an asset into the group`() {
        let group = MockRepositoryFactory.makeAssetPlacementGroup(id: "IPHONE_DYNAMIC_ISLAND_LARGE_PROFILE", placementType: .appScreenshot)

        #expect(group.affordances == [
            "place": "asc asset-placements create --image-id <image-id> --localization-id <localization-id> --placement-group IPHONE_DYNAMIC_ISLAND_LARGE_PROFILE --placement-type APP_SCREENSHOT",
        ])
    }

    @Test func `should show image and video sizes apart in a table`() {
        let group = AssetPlacementGroup(
            id: "DEFAULT_PROFILE", placementType: .productPageHeaderAsset, platform: nil, displayClass: nil,
            feature: "APP_STORE_VERSIONS", sizes: ["5244x2950", "3840x1646"], maxCount: 1,
            imageSizes: ["5244x2950", "3840x1646"], videoSizes: ["3840x1646"]
        )

        #expect(AssetPlacementGroup.tableHeaders == ["Type", "Group", "Platform", "Display Class", "Feature", "Image Sizes", "Video Sizes", "Max"])
        #expect(group.tableRow == [
            "PRODUCT_PAGE_HEADER_ASSET", "DEFAULT_PROFILE", "-", "-", "APP_STORE_VERSIONS",
            "5244x2950, 3840x1646", "3840x1646", "1",
        ])
    }

    static func json(_ value: some Encodable) throws -> String? {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
        return String(data: try encoder.encode(value), encoding: .utf8)
    }
}
