import SwiftUI

struct GView: View {
    @EnvironmentObject var store: UserJourneyStore
    @State private var showProfile = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                LinearGradient(
                    colors: [Color.green.opacity(0.3), Color.green.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        // Header Section
                        VStack(alignment: .leading, spacing: 8) {
                            Text("G")
                                .font(.system(size: 80, weight: .bold, design: .rounded))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.green, .mint],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .shadow(color: .green.opacity(0.3), radius: 10, x: 0, y: 5)
                            
                            Text("Gentle to Self")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundColor(.primary)
                            
                            Text("Being gentle with yourself means treating yourself with the same kindness and compassion you would offer a friend.")
                                .font(.body)
                                .foregroundColor(.secondary)
                                .padding(.top, 4)
                        }
                        .padding(.horizontal)
                        .padding(.top, 20)
                        
                        Divider()
                            .padding(.horizontal)
                        
                        // Dynamic Content Section
                        VStack(alignment: .leading, spacing: 16) {
                            if store.mainGoal.isEmpty {
                                ContentUnavailableView(
                                    "Set Your Intention",
                                    systemImage: "target",
                                    description: Text("Choose a main goal to get personalized gentle activities.")
                                )
                                .padding(.top, 40)
                            } else {
                                HStack {
                                    Text("Path to: \(store.mainGoal)")
                                        .font(.headline)
                                        .foregroundStyle(.secondary)
                                    
                                    Spacer()
                                    
                                    if store.isGenerating {
                                        ProgressView()
                                    } else {
                                        Button {
                                            Task {
                                                await store.generateActivities()
                                            }
                                        } label: {
                                            Image(systemName: "wand.and.stars")
                                                .foregroundStyle(.green)
                                        }
                                    }
                                }
                                .padding(.horizontal)
                                
                                if store.isGenerating {
                                    VStack(spacing: 20) {
                                        ProgressView()
                                            .scaleEffect(1.5)
                                        Text("Curating your plan...")
                                            .foregroundStyle(.secondary)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.top, 40)
                                } else {
                                    LazyVStack(spacing: 12) {
                                        ForEach(store.activities) { activity in
                                            ActivityRow(activity: activity) {
                                                store.completeActivity(activity)
                                            }
                                        }
                                    }
                                    .padding(.horizontal)
                                }
                            }
                        }
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showProfile = true
                    } label: {
                        Image(systemName: "person.circle")
                            .font(.title3)
                            .foregroundStyle(.primary)
                    }
                }
            }
            .sheet(isPresented: $showProfile) {
                ProfileView()
            }
        }
    }
}

struct ActivityRow: View {
    let activity: Activity
    let onComplete: () -> Void
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(.green.opacity(0.2))
                    .frame(width: 44, height: 44)
                
                Image(systemName: activity.icon)
                    .foregroundStyle(.green)
                    .font(.title3)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(activity.title)
                    .font(.headline)
                Text(activity.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            
            Spacer()
            
            Button(action: onComplete) {
                Image(systemName: "checkmark.circle")
                    .font(.title2)
                    .foregroundStyle(.gray.opacity(0.3))
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    GView()
}
