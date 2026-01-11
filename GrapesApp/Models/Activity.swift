import Foundation

struct Activity: Identifiable, Codable {
    let id: UUID
    let title: String
    let description: String
    let icon: String // SF Symbol name
    let duration: TimeInterval // In seconds
    
    init(id: UUID = UUID(), title: String, description: String, icon: String, duration: TimeInterval) {
        self.id = id
        self.title = title
        self.description = description
        self.icon = icon
        self.duration = duration
    }
}
