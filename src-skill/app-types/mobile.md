# Application Domain Catalog: Mobile Applications (iOS, Android, Cross-Platform)

## 1. Domain Overview
Native and cross-platform mobile development (Swift/SwiftUI, Kotlin/Jetpack Compose, React Native, Flutter) requires strict handling of OS lifecycles, memory constraints, battery efficiency, offline-first data synchronization, secure hardware keychains, and adaptive screen form factors.

---

## 2. Core Architectural & Domain Standards

### 2.1 Screen Lifecycles & State Restoration
- **Lifecycle Awareness**: Gracefully handle active, inactive, background, and suspended states.
- **Process Death & State Restoration**: Save view model state (`SavedStateHandle`, `@SceneStorage`, AsyncStorage) so users do not lose form input when the OS kills the process in background.
- **Deep Linking**: Parse and route Universal Links (iOS) and App Links (Android) through a centralized coordinator/navigator.

### 2.2 Offline-First Architecture & Synchronization
- **Local Persistence**: Use robust ORM/Databases (Room, SwiftData/CoreData, SQLite/Drift, Realm) as the single source of truth.
- **Bidirectional Sync**: Queue mutations locally with UUIDs and sync timestamps; resolve conflicts (Last-Write-Wins, CRDT, or server-priority).
- **Network Resilience**: Check network connectivity state, buffer offline requests, and automatically retry on reconnection with exponential backoff.

### 2.3 Security, Keystores & Permissions
- **Hardware Security**: Store sensitive auth tokens, encryption keys, and credentials in the iOS Keychain or Android Keystore (EncryptedSharedPreferences / BiometricPrompt).
- **Runtime Permissions**: Request permissions just-in-time with clear contextual rationale; handle permanent denials with friendly deep links to system settings.

### 2.4 Performance, Battery & Background Execution
- **Background Tasks**: Use OS-sanctioned background schedulers (`WorkManager` on Android, `BGTaskScheduler` on iOS) to prevent aggressive battery drain and OS process killing.
- **Image Caching & Memory**: Use memory-bounded image loaders (Coil, Glide, Nuke, FastImage) with automatic downsampling to device screen density.
- **Touch Targets**: Ensure minimum interactive touch targets of 48x48dp (Android) / 44x44pt (iOS).

---

## 3. Idiomatic Anti-Patterns to Prohibit in Prompts

- ❌ Storing unencrypted API tokens or user credentials in plain shared preferences or unencrypted local storage.
- ❌ Running heavy computation, database queries, or I/O on the main/UI thread causing jank or ANR (Application Not Responding).
- ❌ Assuming perpetual network connectivity and failing silently when offline.
- ❌ Requesting all system permissions (camera, location, contacts) all at once on initial app launch.
- ❌ Retaining strong references to UI controllers or views in asynchronous closures causing memory leaks.

---

## 4. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Is all heavy I/O, network communication, and database work dispatched to background threads/dispatchers?
- [ ] Are sensitive tokens and credentials stored securely in hardware-backed Keychains/Keystores?
- [ ] Does the app maintain a functional offline state with local persistence and background synchronization?
- [ ] Are runtime permissions requested just-in-time with user-facing rationale and fallback states?
- [ ] Is UI state preserved and restored across app backgrounding and configuration changes (e.g., screen rotation)?
- [ ] Are touch targets sized appropriately (minimum 44x44pt on iOS / 48x48dp on Android)?
```
