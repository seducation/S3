# Project Blueprint

## Overview

This document outlines the structure, design, and features of the Flutter application.

## Style and Design

- The application uses the Material Design library.
- The overall theme is dark.

## Features

### Authentication

- User authentication is handled using Appwrite.
- Users can sign up, sign in, and sign out.
- Unauthenticated users are redirected to the sign-in page.

### Tab Navigation

- The application uses a top tab bar for navigation.
- The available tabs are: 'shorts', 'feature', 'app', 'files', 'following', 'forum', 'music', 'photos', 'chats', 'search tools', 'videos'.
- The 'feature' tab is the default tab when the application starts.
- The tabs can be reordered by the user in the 'search tools' screen.

### Screens

- **Home Screen:** The main screen of the application, containing the tab bar and the content of the selected tab.
- **Profile Screen:** Displays user information and a sign-out button.
- **Sign-In Screen:** Allows users to sign in.
- **Sign-Up Screen:** Allows new users to create an account.
- **Chats Screen:** A screen to display user chats.
- **Tab Manager Screen:** A screen that allows the user to reorder and add new tabs.

## Current Change

- **Goal:** Implement user authentication using Appwrite.
- **Files Modified:**
    - `pubspec.yaml`: Added `appwrite` and `go_router` dependencies.
    - `lib/auth_service.dart`: Created to handle authentication logic.
    - `lib/profile_screen.dart`: Created to display user profile and sign-out button.
    - `lib/signin_screen.dart`: Created for user sign-in.
    - `lib/signup_screen.dart`: Created for user sign-up.
    - `lib/router.dart`: Created to configure routing with `go_router`.
    - `lib/home_screen.dart`: Added a menu icon to navigate to the profile screen.
    - `lib/main.dart`: Updated to initialize the authentication service and the new router configuration.
