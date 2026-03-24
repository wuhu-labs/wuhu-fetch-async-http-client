import WuhuFetch

public struct WuhuFetchAsyncHTTPClient: Sendable {
  public let upstream: WuhuFetch

  public init(upstream: WuhuFetch = .init()) {
    self.upstream = upstream
  }
}
