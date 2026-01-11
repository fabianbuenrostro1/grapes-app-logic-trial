import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            GView()
                .tabItem {
                    Label("G", systemImage: "g.circle.fill")
                }
            
            RView()
                .tabItem {
                    Label("R", systemImage: "r.circle.fill")
                }
            
            AView()
                .tabItem {
                    Label("A", systemImage: "a.circle.fill")
                }
            
            PView()
                .tabItem {
                    Label("P", systemImage: "p.circle.fill")
                }
            
            EView()
                .tabItem {
                    Label("E", systemImage: "e.circle.fill")
                }
            
            SView()
                .tabItem {
                    Label("S", systemImage: "s.circle.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
