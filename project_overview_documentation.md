# Ubtiinc_point – Project Documentation

## Overview

Ubtiinc_point is a unified AI-driven platform combining realtime chat assistance with Azure DevOps
ticket handling inside a single chat console. Supports Android, iOS, and Web using Flutter.

## Key Features

- Realtime AI chat (Gemini-based)
- Azure Boards ticket creation, update, modify
- Guided prompts for Azure services
- Microsoft authentication
- Diligence Fabric authentication
- Secure secrets via server API (not stored locally)
- Multi-platform support
- Clean Architecture + BLoC

## Diligence Fabric Usage

- DF Authentication for login
- DF API connections to validate user identity
- Dual-auth confirmation for secure access

## Tech Stack

- Flutter (Web, Android, iOS)
- Firebase Hosting
- Hasura + NeonDB for backend
- Azure DevOps Boards
- GitHub version handling
- SecureStorage + SharedPreferences
- Gemini AI integration
- Microsoft Authentication

## Architecture

- Clean Architecture
- BLoC state management
- RestAPI networking layer
- Local storage via SharedPreferences/SecureStorage
- Navigation Custom Named Routes

## App Flow

Splash → Login → Onboarding → Home → Chat (AI + Azure Boards) → Profile → Logout

## Setup Instructions

1. Clone repository
2. Run `flutter pub get`
3. Configure environment variables via API server
4. Build for platform: Web/Android/iOS
5. Deploy via Firebase Hosting

## Future Improvements

- Support for more project management tools
- Offline mode
- Custom AI agent builder

## Help

- Refer to the project’s README.md file for all build commands, environment setup steps, and
  detailed configuration instructions.
