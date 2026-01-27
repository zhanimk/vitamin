# Vitan App Blueprint

## Overview

This document outlines the style, design, and features of the Vitan application. It serves as a single source of truth for the project's development.

## Current State

**Version:** 0.1.0
**Features:**
*   Firebase Project Setup (`vitan-new-project-2505`)
*   Firebase Core and Auth dependencies integrated.

**Styling:**
*   Default Flutter theme.

## Development Plan

### Phase 1: Authentication

**Goal:** Implement a complete user authentication flow.

**Steps:**

1.  **[Done]** Set up a new Firebase project.
2.  **[Done]** Enable Email/Password authentication in the Firebase console.
3.  **[Done]** Add `firebase_auth` dependency.
4.  **[In-Progress]** Create a beautiful and functional Login Screen.
    *   Email and Password input fields.
    *   "Login" button.
    *   "Forgot Password" option.
    *   Link to a new Registration Screen.
5.  **[ToDo]** Create a Registration Screen.
6.  **[ToDo]** Implement user state management (logged in / logged out).
7.  **[ToDo]** Create a Home Screen for authenticated users.
