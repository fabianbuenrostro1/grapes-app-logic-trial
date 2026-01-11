---
description: Run the GrapesApp in the iOS Simulator
---

# Run iOS Simulator

To run the application in the iOS simulator, follow these steps:

1. Ensure a simulator is booted.

// turbo
2. Build and run the app on the booted simulator:
```bash
xcodebuild -project GrapesApp.xcodeproj -scheme GrapesApp -configuration Debug -destination 'platform=iOS Simulator,name=iPhone 16 (iOS 26.2)' build
```

3. Install the app (replace path with your actual build path if different):
```bash
xcrun simctl install booted "/Users/fabianbuenrostro/Library/Developer/Xcode/DerivedData/GrapesApp-gvdhlcrozbxflcgjlmtsuhahubgq/Build/Products/Debug-iphonesimulator/GrapesApp.app"
```

// turbo
4. Launch the app on the simulator:
```bash
xcrun simctl launch booted com.grapes.GrapesApp
```
