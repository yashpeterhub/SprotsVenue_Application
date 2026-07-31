# SportsVenue Application 🏟️📱

A comprehensive Flutter mobile application for booking and managing sports turfs. Built for both Android and iOS, this app provides a seamless experience for users to find nearby venues, view availability, and book turf slots securely.

## 🚀 Key Features

*   **Authentication & Backend**: Powered by **Supabase** for secure user authentication, database management (PostgreSQL), and storage.
*   **Location & Maps**: Uses `geolocator` and `geocoding` to find nearby turfs and provide location-based venue search.
*   **Payments Integration**: Secure, real-money transactions are handled via the **Cashfree Payment Gateway** (`flutter_cashfree_pg_sdk`).
*   **Rich UI/UX**:
    *   Beautiful typography with `google_fonts`.
    *   Engaging animations using `lottie`.
    *   Smooth loading states utilizing `shimmer` effects.
*   **Offline Support & Utilities**:
    *   Local caching using `shared_preferences`.
    *   Push and local alerts with `flutter_local_notifications`.
    *   Network status checks using `connectivity_plus`.

## 🛠️ Technology Stack

*   **Framework**: Flutter (SDK ^3.9.2)
*   **State Management**: Provider
*   **Database**: Supabase
*   **Payment Gateway**: Cashfree

## ⚙️ Getting Started

To run this project locally, ensure you have the Flutter SDK installed.

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/yashpeterhub/SprotsVenue_Application.git
    ```
2.  **Install Dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Environment Variables:**
    Ensure you create a `.env` file in the root of your project and configure your Supabase URL, Anon Key, and Cashfree API credentials.
4.  **Run the app:**
    ```bash
    flutter run
    ```

## 🗄️ Database Setup

A `reset_database.sql` script is included in the project for setting up the initial Supabase schema. Please run this in your Supabase SQL editor to initialize the necessary tables.
