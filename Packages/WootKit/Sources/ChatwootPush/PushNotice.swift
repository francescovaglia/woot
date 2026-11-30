import Foundation

/// What Chatwoot sends in a browser push: a generic title and a link to the conversation.
/// It carries no names or message text; the extension fetches those from the server.
public struct PushNotice: Decodable, Sendable, Equatable {
    public let title: String
    public let url: URL
    /// `<notification type>_<conversation>_<notification>`, such as `conversation_mention_42_7`.
    public let tag: String?

    /// Mentions are the only notices about a private note; every other kind is about the chat.
    public var isMention: Bool { tag?.hasPrefix("conversation_mention_") == true }

    /// The server the link points to, to check it matches the signed-in one.
    public var host: String? { url.host() }

    public var accountID: Int? { number(after: "accounts") }

    /// The conversation's display id, which is the id the API uses.
    public var conversationID: Int? { number(after: "conversations") }

    private func number(after component: String) -> Int? {
        let parts = url.pathComponents
        guard let index = parts.firstIndex(of: component), index + 1 < parts.count else { return nil }
        return Int(parts[index + 1])
    }
}
