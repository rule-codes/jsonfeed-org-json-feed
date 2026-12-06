#if Foundation

    public import JSON_Feed
    import IETF_RFC_3986_Foundation_Integration
    import IETF_RFC_3986

    extension JSONFeed.Hub: Encodable, Decodable {

        enum CodingKeys: String, CodingKey {
            case type
            case url
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.init(
                type: try container.decode(String.self, forKey: .type),
                url: try container.decode(IETF.RFC.`3986`.URI.self, forKey: .url)
            )
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(type, forKey: .type)
            try container.encode(url, forKey: .url)
        }
    }

#endif
