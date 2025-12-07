# ReadSphere Blueprint

## Overview

ReadSphere is a mobile application designed for book lovers. It allows users to discover new books, track their reading progress, and personalize their experience.

## Style and Design

*   **Theme:** Dark theme with teal accents.
*   **Gradients:** A consistent gradient is used throughout the app for backgrounds.
*   **Typography:** Clear and readable fonts are used for all text.
*   **Icons:** Material Design icons are used for navigation and actions.

## Features

### User Authentication

*   **Sign Up:** Users can create a new account with a username, email, and password.
*   **Sign In:** Existing users can sign in with their email and password.
*   **Persistent Login:** The app remembers the logged-in user, so they don't have to sign in every time.

### Book Discovery

*   **Popular Books:** The home screen displays a list of popular books.
*   **Other Books:** The home screen also displays a list of other books.
*   **Book Details:** Users can tap on a book to view its details, including the cover, author, rating, and description.

### Personalization

*   **Profile:** Users can view and update their profile information, including their username, a bio, and their favorite genres.
*   **Profile Image:** Users can upload a profile image from their device's gallery. This image is displayed in the menu header.
*   **Favorite Books:** Users can mark books as favorites. These books are saved to their account and can be viewed on the "My Shelf" screen. The first three favorite books are also displayed on the user's profile.
*   **Favorite Genres:** Users can now select multiple favorite genres from a chip-based selection system on the profile screen.

### Rating and Reviews

*   **Add a Review:** Users can add a review to a book, including a star rating and a written comment.
*   **View Reviews:** The book details screen displays a table of all the reviews for that book.
*   **Persistent Reviews:** Reviews are saved to the user's account and persist between sessions.
*   **Dynamic Ratings:** The overall rating of a book is now affected by user reviews. If a book has no reviews, it will display its initial rating. The Sherlock Holmes books have an initial rating of 5.0.

## Navigation

*   **Drawer Menu:** The app has a drawer menu for navigating between the main screens.
*   **Routing:** The `go_router` package is used for navigation.

## Current Plan

This section outlines the plan for the current requested change.

### Improved Genre Selection

*   **Goal:** Replace the multi-select dropdown for genres with a more intuitive chip-based selection system.
*   **Steps:**
    1.  **Remove `multi_select_flutter`:**
        *   The `multi_select_flutter` package was removed from the project.
    2.  **Implement Chip-Based Selection:**
        *   The `profile_screen.dart` file was modified to use `FilterChip` widgets for genre selection.
        *   Users can now tap on a genre to select or deselect it.
