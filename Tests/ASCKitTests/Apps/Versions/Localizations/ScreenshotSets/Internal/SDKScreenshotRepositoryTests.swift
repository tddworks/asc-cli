@preconcurrency import AppStoreConnect_Swift_SDK
import Foundation
import Testing
@testable import ASCKit

@Suite
struct SDKScreenshotRepositoryTests {

    // MARK: - deleteScreenshot

    @Test func `should delete the screenshot from App Store Connect`() async throws {
        let stub = StubAPIClient()

        try await SDKScreenshotRepository(client: stub).deleteScreenshot(screenshotId: "shot-1")

        #expect(stub.requests.map { "\($0.method) \($0.path)" } == ["DELETE /v1/appScreenshots/shot-1"])
    }

    @Test func `should delete the screenshot set from App Store Connect`() async throws {
        let stub = StubAPIClient()

        try await SDKScreenshotRepository(client: stub).deleteScreenshotSet(setId: "set-1")

        #expect(stub.requests.map { "\($0.method) \($0.path)" } == ["DELETE /v1/appScreenshotSets/set-1"])
    }

    // MARK: - listScreenshotSets

    /// `GET /v1/appStoreVersionLocalizations/{id}/appScreenshotSets?include=appScreenshots`, trimmed.
    private func setsResponse(_ sets: (id: String, displayType: String, screenshotIds: [String])...) -> String {
        let data = sets.map { set in
            let shots = set.screenshotIds.map { #"{"type":"appScreenshots","id":"\#($0)"}"# }.joined(separator: ",")
            return """
            {"type":"appScreenshotSets","id":"\(set.id)",
             "attributes":{"screenshotDisplayType":"\(set.displayType)"},
             "relationships":{"appScreenshots":{"data":[\(shots)]}}}
            """
        }
        return #"{"data":[\#(data.joined(separator: ","))],"links":{"self":""}}"#
    }

    @Test func `should list every screenshot set when one is for iPhone Duo`() async throws {
        let stub = StubAPIClient()
        stub.willReturnJSON(setsResponse(
            ("set-1", "APP_IPHONE_DUO", ["shot-1", "shot-2"]),
            ("set-2", "APP_IPHONE_67", ["shot-3"])
        ))

        let sets = try await SDKScreenshotRepository(client: stub).listScreenshotSets(localizationId: "loc-1")

        #expect(sets.map(\.tableRow) == [["set-1", "APP_IPHONE_DUO", "2"], ["set-2", "APP_IPHONE_67", "1"]])
        #expect(sets.map(\.displayTypeName) == ["iPhone Duo", "iPhone 6.7\""])
    }

    @Test func `should show a screenshot set under Apple's own name when asc doesn't know the device yet`() async throws {
        let stub = StubAPIClient()
        stub.willReturnJSON(setsResponse(("set-1", "APP_IPHONE_FUTURE", ["shot-1"])))

        let sets = try await SDKScreenshotRepository(client: stub).listScreenshotSets(localizationId: "loc-1")

        #expect(sets.map(\.tableRow) == [["set-1", "APP_IPHONE_FUTURE", "1"]])
        #expect(sets.map(\.displayTypeName) == ["APP_IPHONE_FUTURE"])
        // Its JSON reads back as the same set
        let decoded = try JSONDecoder().decode(ASCKit.AppScreenshotSet.self, from: JSONEncoder().encode(sets[0]))
        #expect(decoded == sets[0])
    }

    @Test func `should say which localization each screenshot set belongs to`() async throws {
        let stub = StubAPIClient()
        stub.willReturnJSON(setsResponse(("set-1", "APP_IPHONE_67", []), ("set-2", "APP_IPAD_PRO_3GEN_129", [])))

        let sets = try await SDKScreenshotRepository(client: stub).listScreenshotSets(localizationId: "loc-99")

        #expect(sets.map(\.localizationId) == ["loc-99", "loc-99"])
        #expect(sets.map(\.screenshotDisplayType) == [.iphone67, .ipadPro3gen129])
    }

    @Test func `should accept an import into a listed screenshot set`() async throws {
        let stub = StubAPIClient()
        stub.willReturnJSON(setsResponse(("set-1", "APP_IPHONE_67", [])))

        let sets = try await SDKScreenshotRepository(client: stub).listScreenshotSets(localizationId: "loc-1")

        // A set without its repository throws "requires a repository"
        let screenshots = try await sets[0].importScreenshots(entries: [], imageURLs: [:])
        #expect(screenshots.isEmpty)
    }

    // MARK: - listScreenshots

    @Test func `listScreenshots injects setId into each screenshot`() async throws {
        let stub = StubAPIClient()
        stub.willReturn(AppScreenshotsResponse(
            data: [
                AppScreenshot(
                    type: .appScreenshots,
                    id: "img-1",
                    attributes: .init(fileSize: 512_000, fileName: "screen1.png")
                ),
                AppScreenshot(
                    type: .appScreenshots,
                    id: "img-2",
                    attributes: .init(fileSize: 1_024_000, fileName: "screen2.png")
                ),
            ],
            links: .init(this: "")
        ))

        let repo = SDKScreenshotRepository(client: stub)
        let result = try await repo.listScreenshots(setId: "set-77")

        #expect(result.count == 2)
        #expect(result.allSatisfy { $0.setId == "set-77" })
    }

    @Test func `listScreenshots maps fileName and fileSize from SDK attributes`() async throws {
        let stub = StubAPIClient()
        stub.willReturn(AppScreenshotsResponse(
            data: [
                AppScreenshot(
                    type: .appScreenshots,
                    id: "img-1",
                    attributes: .init(fileSize: 2_048_000, fileName: "hero.png")
                ),
            ],
            links: .init(this: "")
        ))

        let repo = SDKScreenshotRepository(client: stub)
        let result = try await repo.listScreenshots(setId: "set-1")

        #expect(result[0].id == "img-1")
        #expect(result[0].fileName == "hero.png")
        #expect(result[0].fileSize == 2_048_000)
    }
}
