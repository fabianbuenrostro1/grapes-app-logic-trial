import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var store: UserJourneyStore
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Main Goal")) {
                    TextField("What is your overarching goal?", text: $store.mainGoal)
                        .autocorrectionDisabled()
                    
                    if store.mainGoal.isEmpty {
                        Text("Examples: Reduce Anxiety, Find Peace, Boost Energy")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                
                Section(header: Text("Your Journey")) {
                    if store.history.isEmpty {
                        Text("No activities completed yet.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(store.history) { activity in
                            HStack {
                                Image(systemName: activity.icon)
                                    .foregroundStyle(.green)
                                Text(activity.title)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Your Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(UserJourneyStore())
}
