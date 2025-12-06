# ReadSphere App Blueprint

## Overview

ReadSphere is a mobile application for book lovers to discover, review, and share recommendations. It features a modern, clean UI with a distinct teal gradient theme.

## Style, Design, and Features

### Initial Version

*   **Theme:**
    *   Dark teal to lighter teal gradient background (`#002e2e` to `#00665f`).
    *   Dark green accents for icons, buttons, and overlays.
    *   Consistent and readable typography.
*   **Screens:**
    *   **Splash Screen:** Fades in the app name "ReadSphere".
    *   **Sign In Screen:** Email and password fields, with a "Sign Up" option.
    *   **Sign Up Screen:** Username, email, and password fields.
    *   **Home Screen:**
        *   Top bar with a burger menu, search, and filter icons.
        *   Horizontally scrolling "Popular Books" section with large cards.
        *   Vertically scrolling "Other Books" section with smaller cards.
    *   **Burger Menu (Drawer):** Navigation to "My Shelf", "My Profile", "Favorites", "Settings", and "Notifications".
    *   **My Shelf Screen:** Displays a list of the user's favorited books.
    *   **My Profile Screen:** Allows users to view and edit their profile information.
    *   **Settings Screen:** Options to change the password and log out.
*   **Functionality:**
    *   User authentication (sign in/sign up).
    *   Persistent user accounts.
    *   Ability to favorite books.
    *   Live updates for the "My Shelf" screen.
    *   Responsive UI for different screen sizes.

## Current Plan

### Phase 1: Project Setup and Core UI

1.  **Initialize Project:** Set up the basic Flutter project structure.
2.  **Add Dependencies:** Include `google_fonts`, `provider`, and `go_router` in `pubspec.yaml`.
3.  **Create Blueprint:** Create this `blueprint.md` file.
4.  **Theming:**
    *   Create a `theme.dart` file to define the app's `ThemeData`, including the color scheme and text styles.
    *   Create a `gradient_container.dart` widget for the consistent background.
5.  **Routing:**
    *   Set up `go_router` with routes for all the screens.
6.  **Create Screen Files:** Create empty `StatefulWidget` or `StatelessWidget` files for all the required screens.
7.  **Implement Splash Screen:** Create the splash screen with the "ReadSphere" text and fade-in animation.
8.  **Implement Auth Screens:**
    *   Build the UI for the Sign In and Sign Up screens.
    *   Add form validation.
9.  **Implement Home Screen:**
    *   Build the layout with the top bar, "Popular Books" section, and "Other Books" section.
    *   Use mock data for the books.
10. **Implement Drawer:** Create the navigation drawer.
11. **Implement Other Screens:** Build the basic UI for "My Shelf", "My Profile", and "Settings".

### Phase 2: Functionality and Data Persistence

1.  **Authentication Logic:**
    *   Use `shared_preferences` to store and retrieve user data.
    *   Implement the sign-in and sign-up logic.
2.  **State Management:**
    *   Use `provider` to manage the authenticated user's state.
    *   Use `provider` to manage the list of favorite books.
3.  **"My Shelf" Functionality:**
    *   Connect the "My Shelf" screen to the favorites list in the provider.
    *   Implement the ability to add/remove books from favorites.
4.  **Profile and Settings Functionality:**
    *   Implement the logic for updating user information and changing the password.
    *   Implement the logout functionality.

### Phase 3: Refinement and Testing

1.  **Animations:** Add smooth transitions between screens.
2.  **Responsiveness:** Ensure the app looks good on different screen sizes.
3.  **Error Handling:** Implement robust error handling for authentication and data fetching.
4.  **Final Touches:** Remove the debug banner and polish the UI.
