import Testing
import WuhuFetch
@testable import WuhuFetchAsyncHTTPClient

@Test func example() async throws {
  let client = WuhuFetchAsyncHTTPClient()
  #expect(String(describing: type(of: client.upstream)) == "WuhuFetch")
}
