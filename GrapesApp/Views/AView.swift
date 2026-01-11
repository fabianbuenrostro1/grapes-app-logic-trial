import SwiftUI

struct AView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color.orange.opacity(0.3), Color.orange.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    Text("A")
                        .font(.system(size: 120, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.orange, .yellow],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .shadow(color: .orange.opacity(0.3), radius: 10, x: 0, y: 5)
                    
                    Text("Accomplishment")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                }
            }
            .navigationTitle("Accomplishment")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    AView()
}
