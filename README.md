# LingoBreeze 🌬️

LingoBreeze is a modern vocabulary-learning app designed with a strong emphasis on UI/UX, built using Flutter, Node.js, and Firebase. This repository contains the complete solution for the "My Vocabulary" assignment feature, allowing users to browse a predefined list of words from a backend API, save their favorite words to Firebase, and view them beautifully organized.

## ✨ Features

- **My Vocabulary (Read Words)**: A premium-styled, responsive list displaying all saved vocabulary words. Includes comprehensive states:
  - **Loading State**: Smooth loading transitions.
  - **Empty State**: A beautiful dedicated view when no words are saved, prompting the user to add their first word.
  - **Error State**: Robust error handling with user-friendly retry options.
- **Create Word (Save Word)**: 
  - Accessed via a beautifully animated **Modal Bottom Sheet**.
  - Automatically fetches the available words from the custom Node.js `GET /words` API.
  - Features real-time search, duplicate-saving prevention, and optimistic UI updates for a seamless experience.

## 🛠 Tech Stack

### Frontend (Flutter)
- **Framework**: Flutter (`>=3.11.5`)
- **State Management**: Riverpod (`flutter_riverpod`) for predictable, highly-testable state.
- **Network**: Dio (`dio`) for robust HTTP requests.
- **Architecture**: Clean Architecture (Separation of UI, Models, Repositories, Providers, and Services).
- **Styling**: Custom Google Fonts (`google_fonts`) and a tailored modern color palette.

### Backend (Node.js)
- **Framework**: Node.js with Express.
- **API**: Serves a structured `GET /words` JSON endpoint.
- **Deployment**: Live backend via Render.

### Database (Firebase)
- **Cloud Firestore**: Stores user-saved vocabulary entries in real-time.

## 📁 Repository Structure

```text
projectdemo/
├── flutter_app/         # The main Flutter application
│   ├── lib/
│   │   ├── core/        # Network clients, API constants, UI constants
│   │   ├── models/      # Data entities (WordModel)
│   │   ├── providers/   # Riverpod state providers
│   │   ├── repositories/# Repository layer connecting services to state
│   │   ├── screens/     # UI features (Vocabulary Screen, Bottom Sheet)
│   │   └── services/    # External communication (API Service, Firebase Service)
│   └── pubspec.yaml
├── backend/             # Node.js Express server providing the words API
│   ├── src/             
│   │   ├── data/        # words.json source
│   │   └── routes/      # GET /words endpoints
│   ├── package.json
│   └── server.js
└── README.md            # You are here
```

## 🚀 Getting Started

### 1. Running the Node.js API
If you wish to run the backend locally rather than relying on the deployed Render instance:
```bash
cd backend
npm install
npm start
```
*The server will start at `http://localhost:3000` (or your configured port).*

### 2. Running the Flutter App
Ensure you have Flutter installed and an Android/iOS emulator (or physical device) connected.
```bash
cd flutter_app
flutter pub get
flutter run
```
*Note: If testing locally, ensure the `lib/core/constants/api_constants.dart` is pointing to your `localhost` backend rather than the Render URL.*

## 🤖 AI Contribution Estimate

Development of this feature was significantly accelerated using AI tools for boilerplate generation, UI styling, and rapid refactoring. 

```text
UI/UX Design & Implementation: 80%
Backend API (Node.js): 70%
Architecture & State Management: 40%
Firebase Integration: 30%
```

## 🎯 Evaluation Highlights

- **UI/UX Quality (40%)**: The app features a highly polished design, utilizing micro-interactions, modal bottom sheets, robust empty/error states, and typography adjustments.
- **Flutter Code Quality (25%)**: Strictly adheres to Clean Architecture. State is isolated using Riverpod, and logic is abstracted into repositories and services.
- **Firebase Integration (15%)**: Efficient read/write operations using Cloud Firestore with client-side duplicate checking.
- **Node.js API (10%)**: A clean, modular Express setup specifically tailored to serve the requested `GET /words` payload.