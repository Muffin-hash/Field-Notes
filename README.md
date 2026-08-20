FieldNotes — ASL Internship Mobile Week 5
FieldNotes is a cross-platform Flutter reference application created for Advance Soft Logics Remote Internship Program, Mobile App Development Track, Week 5. The project demonstrates state management, offline-aware data access, debounced search, permission-safe UI, and a consistent visual treatment for loading, error, and empty states.
Scope note: The attached Week 5 brief assumes the Week 4 Firebase project already exists. This repository includes a safe demo fallback so the interface can be reviewed without exposing Firebase credentials. To connect the application to a real Firebase project, add the platform-specific generated configuration files locally and run the Firebase setup command for the target platforms.
Implemented requirements
Requirement	Implementation
Refactor at least two features with Provider/Riverpod	fieldNotesProvider manages the Firestore-backed notes list; locationPermissionProvider manages device-feature permission state.
Firestore offline persistence	FirebaseFirestore.instance.settings enables persistence and unlimited cache size during initialization.
Explicit offline detection	connectivity_plus feeds connectivityProvider, which drives a non-blocking offline banner.
Last-known/cached data	Firestore snapshots include metadata changes; the repository falls back to local demo notes when Firebase is unavailable.
Consistent loading/error/empty states	lib/widgets/state_views.dart is reused by data-driven screens and search results.
Debounced frequent input	SearchDebouncer delays search state updates by 300 ms.
Dedicated provider folder	All Riverpod notifiers and provider definitions are in lib/providers/.
Visual polish	Centralized Material 3 theme, color tokens, rounded cards, consistent spacing, and typography.
Bonus provider test	test/notes_search_provider_test.dart verifies the debounce behavior.
Permission-safe behavior	The location permission state can represent denial without crashing or blocking cached notes.
Pull-to-refresh	The notes list is wrapped in RefreshIndicator.

Quick start
Install Flutter 3.22 or newer and verify the toolchain with flutter doctor. From the project root, run:
flutter pub get
flutter analyze
flutter test
flutter run
For a Firebase-backed run, configure Firebase using the official FlutterFire workflow, keep generated configuration files out of version control when appropriate, and populate the field_notes collection with the fields used by FieldNote.fromMap. No secrets or absolute environment-specific paths are committed in this repository.
State-management approach
Riverpod was selected because it keeps state logic independent from widget-building logic, makes providers easy to override in tests, and supports incremental migration from setState. Local transient state remains local to widgets, while shared application state is exposed through providers.
The notes stream is modeled as StreamProvider<List<FieldNote>>. The search field writes through NotesSearchNotifier, which debounces updates to reduce unnecessary filtering and future Firestore query work. filteredNotesProvider derives the visible list without mutating the source stream. Device permission state is managed separately by LocationPermissionNotifier, demonstrating a second refactored feature.
Offline behavior
At startup, the app attempts Firebase initialization and enables Cloud Firestore persistence. The connectivity provider separately reports whether a network interface is available. When the device is offline, the UI shows a clear banner but continues rendering cached or fallback notes. If no cached records exist, the app displays a non-crashing empty state. If a refresh fails, the user sees a retry state rather than a red-screen exception.
Connectivity is treated as a user-interface signal, not as proof that a request will succeed. Firestore remains the source of truth for synchronization; the UI remains useful while a connection is temporarily unavailable.
Detailed file structure
asl-internship-mobile-week5-manus/
├── README.md
├── pubspec.yaml
├── assets/
│   └── .gitkeep                         # Reserved for local assets/config support
├── lib/
│   ├── main.dart                        # App bootstrap, Firebase, Firestore cache setup
│   ├── models/
│   │   └── field_note.dart               # Immutable domain model and Firestore mapping
│   ├── providers/
│   │   └── field_notes_provider.dart     # Notes stream, search, filtering, permission state
│   ├── screens/
│   │   └── home_screen.dart              # Main dashboard and state-aware list screen
│   ├── services/
│   │   ├── connectivity_service.dart     # Connectivity stream and search debouncer
│   │   └── field_notes_repository.dart   # Firestore access and fallback cached data
│   ├── theme/
│   │   └── app_theme.dart                 # Shared Material 3 colors and component styling
│   └── widgets/
│       └── state_views.dart               # Offline, loading, error, and empty components
├── test/
│   └── notes_search_provider_test.dart    # Provider-level debounce test
└── docs/
    ├── internship_report.md               # Detailed Week 5 report with screenshots
    ├── generate_screenshots.py            # Reproducible documentation screenshot generator
    └── screenshots/
        ├── 01_dashboard_online.png
        ├── 02_dashboard_offline.png
        ├── 03_dashboard_search.png
        └── 04_dashboard_permission_safe.png
Suggested Git history
Use small, descriptive commits such as chore: add Riverpod and connectivity dependencies, feat: enable Firestore offline persistence, refactor: move notes state into providers, feat: add debounced search, ui: standardize loading and error states, and docs: add Week 5 report and screenshots. The internship brief explicitly evaluates commit history, so the repository should be pushed to a public GitHub repository with meaningful incremental commits.
References
