import Foundation

protocol ActivityGenerator {
    func generateActivities(for goal: String, history: [Activity]) async throws -> [Activity]
}

class MockActivityGenerator: ActivityGenerator {
    func generateActivities(for goal: String, history: [Activity]) async throws -> [Activity] {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 2 * 1_000_000_000)
        
        // Mock data based on goal (simple logic for demo)
        let relaxationActivities = [
            Activity(title: "Deep Breathing", description: "Take 5 deep breaths, holding for 4 seconds each.", icon: "wind", duration: 300),
            Activity(title: "Nature Walk", description: "A gentle 15-minute walk focusing on your surroundings.", icon: "figure.walk", duration: 900),
            Activity(title: "Gratitude Journaling", description: "Write down 3 things you are grateful for today.", icon: "pencil.and.outline", duration: 300),
            Activity(title: "Warm Tea", description: "Mindfully prepare and drink a cup of herbal tea.", icon: "cup.and.saucer.fill", duration: 600),
            Activity(title: "Listen to Music", description: "Listen to a calming song with your eyes closed.", icon: "music.note", duration: 300)
        ]
        
        let energyActivities = [
            Activity(title: "Quick Stretch", description: "Reach for the sky and touch your toes.", icon: "figure.cross.training", duration: 120),
            Activity(title: "Hydrate", description: "Drink a full glass of cool water.", icon: "drop.fill", duration: 60),
            Activity(title: "Power Pose", description: "Stand tall like a superhero for 2 minutes.", icon: "figure.arms.open", duration: 120),
            Activity(title: "Dance Break", description: "Dance to one upbeat song.", icon: "figure.dance", duration: 200),
            Activity(title: "Tidy Up", description: "Spend 5 minutes organizing your immediate space.", icon: "trash", duration: 300)
        ]
        
        if goal.lowercased().contains("energy") || goal.lowercased().contains("active") {
            return energyActivities
        } else {
            return relaxationActivities
        }
    }
}
