#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import JSON_Feed
    import JSON_Feed_Foundation_Integration
    import Testing

    extension Allocations {
        static let documents = (
            attachment: Data(#"{"url":"https://example.com/a.mp3","mime_type":"audio/mpeg"}"#.utf8),
            author: Data(#"{"name":"A"}"#.utf8),
            hub: Data(#"{"type":"WebSub","url":"https://example.com/hub"}"#.utf8),
            item: Data(#"{"id":"1"}"#.utf8),
            feed: Data(#"{"version":"https://jsonfeed.org/version/1.1","title":"T","items":[]}"#.utf8)
        )

        static func decoded<Value: Decodable>(_ type: Value.Type, _ data: Data) -> Value? {
            try? JSONDecoder().decode(type, from: data)
        }

        static func decoding<Value: Decodable>(_ call: String, _ type: Value.Type, _ data: Data, expected: UInt) {
            let decoder = JSONDecoder()
            Self.record(call, expected: expected) {
                Benchmark.consume(try? decoder.decode(type, from: data))
            }
        }

        static func encoding<Value: Encodable>(_ call: String, _ value: Value?, expected: UInt) {
            let encoder = JSONEncoder()
            Self.record(call, expected: expected) {
                Benchmark.consume(try? encoder.encode(value))
            }
        }

        @Test
        func `JSONFeed.Attachment.init(from:)`() {
            Self.decoding("JSONFeed.Attachment.init(from:)", JSONFeed.Attachment.self, Self.documents.attachment, expected: 33)
        }

        @Test
        func `JSONFeed.Attachment.encode(to:)`() {
            let value = Self.decoded(JSONFeed.Attachment.self, Self.documents.attachment)
            Self.encoding("JSONFeed.Attachment.encode(to:)", value, expected: 13)
        }

        @Test
        func `JSONFeed.Author.init(from:)`() {
            Self.decoding("JSONFeed.Author.init(from:)", JSONFeed.Author.self, Self.documents.author, expected: 10)
        }

        @Test
        func `JSONFeed.Author.encode(to:)`() {
            let value = Self.decoded(JSONFeed.Author.self, Self.documents.author)
            Self.encoding("JSONFeed.Author.encode(to:)", value, expected: 9)
        }

        @Test
        func `JSONFeed.Hub.init(from:)`() {
            Self.decoding("JSONFeed.Hub.init(from:)", JSONFeed.Hub.self, Self.documents.hub, expected: 27)
        }

        @Test
        func `JSONFeed.Hub.encode(to:)`() {
            let value = Self.decoded(JSONFeed.Hub.self, Self.documents.hub)
            Self.encoding("JSONFeed.Hub.encode(to:)", value, expected: 11)
        }

        @Test
        func `JSONFeed.Item.init(from:)`() {
            Self.decoding("JSONFeed.Item.init(from:)", JSONFeed.Item.self, Self.documents.item, expected: 11)
        }

        @Test
        func `JSONFeed.Item.encode(to:)`() {
            let value = Self.decoded(JSONFeed.Item.self, Self.documents.item)
            Self.encoding("JSONFeed.Item.encode(to:)", value, expected: 4)
        }

        @Test
        func `JSONFeed.Feed.init(from:)`() {
            Self.decoding("JSONFeed.Feed.init(from:)", JSONFeed.Feed.self, Self.documents.feed, expected: 32)
        }

        @Test
        func `JSONFeed.Feed.encode(to:)`() {
            let value = Self.decoded(JSONFeed.Feed.self, Self.documents.feed)
            Self.encoding("JSONFeed.Feed.encode(to:)", value, expected: 14)
        }
    }
#endif
