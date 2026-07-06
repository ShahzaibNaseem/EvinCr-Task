# EvinCr Vibrant Wellness

A premium wellness tracking and training application built with Flutter.

## 1. Dependencies Used & Why

*   **provider**: Used for robust state management and handling the reactive data flow between controllers and views.
*   **http**: Used for handling API communication and loading daily data feeds.
*   **google_fonts**: Integrated to load premium custom typography assets dynamically.
*   **intl**: Used to format dates, times, and week ranges.

---

## 2. Project Structure

```text
lib/
 ├── models/       # Data representation classes (e.g. TaskModel, WorkoutModel)
 ├── views/        # Pages and screens (e.g. HomeView, PlanView, MoodView)
 ├── controllers/  # Business logic providers (e.g. TaskController)
 ├── widgets/      # Reusable visual components (e.g. BottomNavBar, PrimaryButton)
 └── utils/        # Global tokens, color palettes, and typography definitions
```

*   **models/**: Defines structured Dart objects and JSON serialization handlers to safely map data.
*   **views/**: Responsible for rendering the UI layout and handling screen-level gestures and routing.
*   **controllers/**: Serves as the middle layer, executing background tasks and exposing state listeners to views.
*   **widgets/**: Reusable visual elements divided into specific features (e.g., home, plan, mood) to maintain clean and modular code.
*   **utils/**: Houses application-wide constants, spacing guidelines, typography definitions, and colors.

---

## 3. App Screenshots

*   **Nutrition Dashboard**:
    ![Nutrition Dashboard](assets/Nutritions%20Screen.png)

*   **Training Calendar**:
    ![Training Calendar](assets/Plan.png)

*   **Interactive Mood Selector**:
    ![Mood Selector](assets/Mood%20Screen.png)

[View Screenshots Folder](https://github.com/ShahzaibNaseem/EvinCr-Task/tree/main/assets)

---

## 4. App Video

[Watch App Demo Video](https://drive.google.com/file/d/1ZRe3RlXQN0oxOfgu5kPmaYcbad_QFAhf/view?usp=sharing)

---

## 5. App APK

[Download APK](https://github.com/ShahzaibNaseem/EvinCr-Task/raw/main/apk/app-release.apk)
