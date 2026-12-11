extension JSONFeed {

    @frozen public enum Error: Swift::Error, Hashable, Sendable {
        case itemRequiresContent(description: String)
        case invalidVersion(description: String)
    }
}
