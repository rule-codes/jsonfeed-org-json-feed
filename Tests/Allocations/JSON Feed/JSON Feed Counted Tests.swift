#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import IETF_RFC_3986
    import IETF_RFC_9110
    import JSON_Feed
    import Testing

    extension Allocations {
        static let address = try? IETF.RFC.`3986`.URI("https://example.com/a.mp3")
        static let attachment = Self.address.map {
            JSONFeed.Attachment(url: $0, mimeType: .mp3, durationInSeconds: Cardinal(UInt(180)))
        }

        @Test
        func `JSONFeed.Attachment.init(url:mimeType:title:sizeInBytes:durationInSeconds:)`() {
            let url = Self.address!
            Self.record("JSONFeed.Attachment.init(url:mimeType:title:sizeInBytes:durationInSeconds:)", expected: 0) {
                Benchmark.consume(
                    JSONFeed.Attachment(
                        url: url,
                        mimeType: .mp3,
                        title: "A",
                        sizeInBytes: Cardinal(UInt(1)),
                        durationInSeconds: Cardinal(UInt(180))
                    )
                )
            }
        }

        @Test
        func `JSONFeed.Attachment.init(url:mimeType:title:sizeInBytes:duration:)`() {
            let url = Self.address!
            Self.record("JSONFeed.Attachment.init(url:mimeType:title:sizeInBytes:duration:)", expected: 0) {
                Benchmark.consume(
                    JSONFeed.Attachment(
                        url: url,
                        mimeType: .mp3,
                        title: "A",
                        sizeInBytes: Cardinal(UInt(1)),
                        duration: .seconds(180)
                    )
                )
            }
        }

        @Test
        func `JSONFeed.Attachment.duration`() {
            let attachment = Self.attachment
            Self.record("JSONFeed.Attachment.duration", expected: 0) {
                Benchmark.consume(attachment?.duration)
            }
        }

        @Test
        func `JSONFeed.Hub.init(type:url:)`() {
            let url = Self.address!
            Self.record("JSONFeed.Hub.init(type:url:)", expected: 0) {
                Benchmark.consume(JSONFeed.Hub(type: "WebSub", url: url))
            }
        }
    }
#endif
