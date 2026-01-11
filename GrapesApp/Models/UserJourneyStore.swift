import Foundation
import SwiftUI

class UserJourneyStore: ObservableObject {
    @Published var mainGoal: String = "" {
        didSet {
            // Regenerate activities when goal changes
            if !mainGoal.isEmpty {
                Task {
                    await generateActivities()
                }
            }
        }
    }
    @Published var activities: [Activity] = []
    @Published var history: [Activity] = []
    @Published var isGenerating: Bool = false
    
    private let activityGenerator: ActivityGenerator
    
    init(generator: ActivityGenerator = MockActivityGenerator()) {
        self.activityGenerator = generator
    }
    
    @MainActor
    func generateActivities() async {
        guard !mainGoal.isEmpty else { return }
        
        isGenerating = true
        defer { isGenerating = false }
        
        do {
            let newActivities = try await activityGenerator.generateActivities(for: mainGoal, history: history)
            self.activities = newActivities
        } catch {
            print("Error generating activities: \(error)")
            // Handle error state if needed
        }
    }
    
    func completeActivity(_ activity: Activity) {
        history.append(activity)
        // In a real app, we might remove it from 'activities' or mark it done
    }
}
