public import Cardinal
public import IETF_RFC_3986
public import IETF_RFC_9110

extension JSONFeed {

    @frozen public struct Attachment: Hashable, Sendable {

        public let url: IETF.RFC.`3986`.URI

        public let mimeType: IETF.RFC.`9110`.MediaType

        public let title: String?

        public let sizeInBytes: Cardinal?

        public let durationInSeconds: Cardinal?

        public init(
            url: IETF.RFC.`3986`.URI,
            mimeType: IETF.RFC.`9110`.MediaType,
            title: String? = nil,
            sizeInBytes: Cardinal? = nil,
            durationInSeconds: Cardinal? = nil
        ) {
            self.url = url
            self.mimeType = mimeType
            self.title = title
            self.sizeInBytes = sizeInBytes
            self.durationInSeconds = durationInSeconds
        }

        public init(
            url: IETF.RFC.`3986`.URI,
            mimeType: IETF.RFC.`9110`.MediaType,
            title: String? = nil,
            sizeInBytes: Cardinal? = nil,
            duration: Swift::Duration
        ) {
            self.url = url
            self.mimeType = mimeType
            self.title = title
            self.sizeInBytes = sizeInBytes
            self.durationInSeconds = Cardinal(UInt(clamping: duration.components.seconds))
        }
    }
}

extension JSONFeed.Attachment {

    public var duration: Swift::Duration? {
        guard let seconds = durationInSeconds else { return nil }
        return .seconds(Int(clamping: seconds))
    }
}

extension JSONFeed.Attachment {

    @_disfavoredOverload
    @available(
        *,
        deprecated,
        message: "pass sizeInBytes and durationInSeconds as Cardinal, such as Cardinal(UInt(clamping: n))"
    )
    public init(
        url: IETF.RFC.`3986`.URI,
        mimeType: IETF.RFC.`9110`.MediaType,
        title: String? = nil,
        sizeInBytes: Int? = nil,
        durationInSeconds: Int? = nil
    ) {
        self.init(
            url: url,
            mimeType: mimeType,
            title: title,
            sizeInBytes: sizeInBytes.map { Cardinal(UInt(clamping: $0)) },
            durationInSeconds: durationInSeconds.map { Cardinal(UInt(clamping: $0)) }
        )
    }

    @_disfavoredOverload
    @available(*, deprecated, message: "pass sizeInBytes as Cardinal, such as Cardinal(UInt(clamping: n))")
    public init(
        url: IETF.RFC.`3986`.URI,
        mimeType: IETF.RFC.`9110`.MediaType,
        title: String? = nil,
        sizeInBytes: Int?,
        duration: Swift::Duration
    ) {
        self.init(
            url: url,
            mimeType: mimeType,
            title: title,
            sizeInBytes: sizeInBytes.map { Cardinal(UInt(clamping: $0)) },
            duration: duration
        )
    }
}
