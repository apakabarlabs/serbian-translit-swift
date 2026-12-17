import Foundation
import Testing

struct CorpusSyncTests {
  static let copies = [
    ("serbian_translit/data/rules.yaml", "Sources/SerbianTranslit/Resources/rules.yaml"),
    ("tests/tests.yaml", "Tests/SerbianTranslitTests/Resources/tests.yaml"),
  ]

  @Test(arguments: copies)
  func matchesLeadingPort(source: String, copy: String) async throws {
    let base = "https://raw.githubusercontent.com/apakabarlabs/serbian-translit-python/main/"
    let url = try #require(URL(string: base + source))
    let (published, response) = try await URLSession.shared.data(from: url)
    let http = try #require(response as? HTTPURLResponse)
    try #require(http.statusCode == 200)

    let root = URL(fileURLWithPath: #filePath)
      .deletingLastPathComponent()
      .deletingLastPathComponent()
      .deletingLastPathComponent()
    let local = try Data(contentsOf: root.appendingPathComponent(copy))
    #expect(local == published, "Run make sync-yaml in serbian-translit-python.")
  }
}
