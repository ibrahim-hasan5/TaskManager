# Task Management App

A robust and scalable Task Management application built with Flutter. This application allows users to organize their daily tasks efficiently, featuring secure authentication, task categorization by status, and profile management.

## 🚀 Features

*   **User Authentication**: Secure Login and Registration system.
*   **Password Recovery**: Forgot password flow with Email and 6-digit OTP verification.
*   **Task Management**:
    *   Create new tasks.
    *   View tasks categorized by status (New, Progress, Completed, Canceled).
    *   Update task status dynamically.
    *   Delete tasks.
    *   Dashboard with task status counts.
*   **Profile Management**: Update user profile information.
*   **State Management**: Powered by [GetX](https://pub.dev/packages/get) for fast and reliable state and route management.
*   **API Integration**: Fully integrated with a custom RESTful backend API.

## 🛠️ Tech Stack & Packages

*   **Framework**: [Flutter](https://flutter.dev/)
*   **Language**: Dart
*   **State Management & Routing**: `get`
*   **Networking**: `http`
*   **Local Storage**: `shared_preferences` (for saving Auth Tokens locally)
*   **Assets & Media**: `flutter_svg`, `image_picker`
*   **UI Icons**: `cupertino_icons`

## 📱 Screenshots
*(Consider replacing these placeholders with actual screenshots of your app)*

| Login Screen | Task Dashboard | Add New Task |
| :---: | :---: | :---: |
| <img src="https://via.placeholder.com/200x400.png?text=Login+Screen" width="200"/> | <img src="https://via.placeholder.com/200x400.png?text=Task+Dashboard" width="200"/> | <img src="https://via.placeholder.com/200x400.png?text=Add+New+Task" width="200"/> |

## ⚙️ Installation & Setup

1.  **Clone the repository**
    ```bash
    git clone https://github.com/your-username/taskmanagement.git
    cd taskmanagement
    ```

2.  **Install dependencies**
    ```bash
    flutter pub get
    ```

3.  **Run the application**
    ```bash
    flutter run
    ```

## 🌐 API Endpoints

The application consumes the following core API endpoints:
*   `POST /registration` - Register a new user
*   `POST /login` - User login
*   `POST /profileUpdate` - Update user profile
*   `POST /createTask` - Create a new task
*   `GET /listTaskByStatus/:status` - Get tasks by status
*   `GET /updateTaskStatus/:id/:status` - Update a task's status
*   `GET /deleteTask/:id` - Delete a specific task
*   `GET /taskStatusCount` - Get the count of tasks for each status
*   `GET /RecoverVerifyEmail/:email` - Send OTP for password reset
*   `GET /RecoverVerifyOTP/:email/:otp` - Verify password reset OTP
*   `POST /RecoverResetPass` - Reset user password

## 📝 Folder Structure

```text
lib/
 ├── data/            # Network layer, API URLs, and Auth utilities
 ├── ui/
 │   ├── screens/     # Application screens (Login, Tasks, OTP, etc.)
 │   └── widgets/     # Reusable custom UI components (Buttons, Backgrounds, etc.)
 └── main.dart        # Application entry point
```

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!
Feel free to check the [issues page](https://github.com/your-username/taskmanagement/issues).

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
