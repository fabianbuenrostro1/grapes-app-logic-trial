import SwiftUI

struct PView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color.purple.opacity(0.3), Color.purple.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    Text("P")
                        .font(.system(size: 120, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.purple, .pink],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .shadow(color: .purple.opacity(0.3), radius: 10, x: 0, y: 5)
                    
                    Text("Pleasure")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                }
            }
            .navigationTitle("Pleasure")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    PView()
}
