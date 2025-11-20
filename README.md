# Learn Isolates

A Flutter educational project demonstrating the use of **Dart Isolates** for handling heavy computational tasks without blocking the main UI thread.

## 📋 Project Overview

This project showcases how to use Dart Isolates to perform CPU-intensive operations (like parsing large JSON payloads) in a background thread, preventing UI freezing and maintaining a smooth user experience.

## ✨ Features

- **Isolate-based JSON Parsing**: Demonstrates manual isolate spawning for heavy JSON processing
- **Product Listing**: Fetches and displays products from a fake store API
- **Smooth Scrolling**: Implements scroll-to-top and scroll-to-bottom functionality
- **State Management**: Uses BLoC/Cubit pattern for managing application state
- **Performance Optimization**: Handles large datasets (500x duplicated API responses) without blocking the UI

## 🏗️ Architecture

The project is structured around several key components:

### Core Files

- **`product_isolate.dart`**: Contains the isolate entry point for heavy JSON parsing
- **`products_repository.dart`**: Handles API calls and manages isolate communication
- **`products_cubit.dart`**: State management using Cubit pattern
- **`products_screen.dart`**: UI layer displaying the product list
- **`product_model.dart`**: Data model for products
- **`products_parser.dart`**: Helper for parsing product data

### Isolate Communication Flow

1. Fetch data from API (`https://fakestoreapi.com/products`)
2. Create a ReceivePort for isolate communication
3. Spawn isolate with `productIsolateEntryPoint`
4. Pass JSON string and SendPort to the isolate
5. Isolate performs heavy parsing and sends results back
6. Main thread receives parsed data and updates UI

## 🛠️ Technologies Used

- **Flutter SDK**: ^3.9.2
- **flutter_bloc**: ^9.1.1 - State management
- **http**: ^1.6.0 - API requests
- **Dart Isolates**: For concurrent programming

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (version 3.9.2 or higher)
- Dart SDK
- An IDE (VS Code, Android Studio, or IntelliJ IDEA)

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd learn_isolates
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## 📱 Usage

Once the app is running:

1. The app will automatically fetch products from the API
2. A loading indicator displays while data is being processed in the isolate
3. Once loaded, scroll through the product list
4. Use floating action buttons to quickly navigate to top/bottom of the list

## 🎓 Learning Points

This project demonstrates:

- **Manual Isolate Spawning**: Using `Isolate.spawn()` instead of `compute()`
- **Port Communication**: Using SendPort and ReceivePort for isolate messaging
- **Heavy Computation**: Simulating CPU-intensive tasks by duplicating API responses 500 times
- **Non-blocking UI**: Keeping the UI responsive during heavy processing
- **BLoC Pattern**: Clean state management architecture

## 📚 Resources

To learn more about Dart Isolates and Flutter development:

- [Dart Isolates Documentation](https://dart.dev/guides/language/concurrency)
- [Flutter Concurrency Guide](https://docs.flutter.dev/perf/isolates)
- [Flutter BLoC Documentation](https://bloclibrary.dev/)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)

## 📄 License

This is an educational project for learning purposes.
