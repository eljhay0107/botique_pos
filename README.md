# botique_pos — Team Setup & Step 6 Instructions

This repository contains the Boutique Clothing Shops MVP Flutter app.

Use this README for team onboarding (Step 6).

## Quick start (for all team members)

1. Clone the repository:

```bash
git clone https://github.com/eljhay0107/botique_pos.git
cd botique_pos
```

2. Install dependencies:

```bash
flutter pub get
```

3. Configure platform tooling:
- For Android: install Android Studio and the Android SDK; verify with `flutter doctor`.
- For Windows desktop builds: install Visual Studio with "Desktop development with C++" workload.

4. Open the project in your IDE (VS Code recommended).

## Step 6 — AI Chat context (do this first in your IDE's AI Chat)

As the first message you send to the AI Chat in your IDE, paste the prioritized core features and user flows produced during Step 3. This gives the AI context for all following prompts.

Example prompt to paste once (replace bracketed section with the Step 3 content):

```
Here are the prioritized core features with user flows for our Boutique Clothing Shops app for Boutique Clothing Shops:
[paste the prioritized feature list and user flows you got from Step 3]
```

Notes:
- Member 1 (the repository owner) can skip the initial clone step but should still paste the Step 3 context into their IDE AI Chat if they will use the assistant.
- If you plan to build for Android, make sure your `ANDROID_HOME` / `ANDROID_SDK_ROOT` is correctly configured.

## Helpful commands

Open project:
```bash
code .
```

Run analyzer:
```bash
flutter analyze
```

Run the app (example for Windows desktop):
```bash
flutter run -d windows
```

---

If you want, the project includes domain scaffolding for the User Accounts & Profiles feature (see `lib/features/user_account/domain`).

Questions or issues? Open a GitHub Issue in this repo.
# botique_pos

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
