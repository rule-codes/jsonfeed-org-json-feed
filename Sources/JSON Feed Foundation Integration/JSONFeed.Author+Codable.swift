#if Foundation

    public import JSON_Feed
    import IETF_RFC_3986_Foundation_Integration
    import IETF_RFC_3986

    extension JSONFeed.Author: Encodable, Decodable {

        enum CodingKeys: String, CodingKey {
            case name
            case url
            case avatar
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.init(
                name: try container.decodeIfPresent(String.self, forKey: .name),
                url: try container.decodeIfPresent(IETF.RFC.`3986`.URI.self, forKey: .url),
                avatar: try container.decodeIfPresent(IETF.RFC.`3986`.URI.self, forKey: .avatar)
            )
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(name, forKey: .name)
            try container.encodeIfPresent(url, forKey: .url)
            try container.encodeIfPresent(avatar, forKey: .avatar)
        }
    }

#endif
