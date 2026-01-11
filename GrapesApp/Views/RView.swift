import SwiftUI

struct RView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color.red.opacity(0.3), Color.red.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    Text("R")
                        .font(.system(size: 120, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.red, .orange],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .shadow(color: .red.opacity(0.3), radius: 10, x: 0, y: 5)
                    
                    Text("Relaxation")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                }
            }
            .navigationTitle("Relaxation")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    RView()
}
