@main
struct GrapesAppApp: App {
    @StateObject private var userJourneyStore = UserJourneyStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(userJourneyStore)
        }
    }
}
