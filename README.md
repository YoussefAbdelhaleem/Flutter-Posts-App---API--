# 📌 Flutter Posts App  

A simple Flutter application that fetches **Posts** from the [JSONPlaceholder](https://jsonplaceholder.typicode.com/posts) API and displays them in a **ListView**.  

---

## 🚀 Features  
- Uses **Dio** package to fetch data from API.  
- Displays **Posts** data (title + body).  
- **Loading Indicator** while fetching data.  
- Simple UI using **Material Design**.  

---

## 📂 Project Structure  

```
lib/
│── main.dart          // Entry point of the application
│── post_screen.dart   // Main screen that displays posts
│── post_model.dart    // Model representing a post
```

---

## 🛠️ Requirements  

- Flutter SDK  
- Dart  
- Dio package (added in pubspec.yaml)  

```yaml
dependencies:
  flutter:
    sdk: flutter
  dio: ^5.0.0
```

---

## ▶️ How to Run  

1. Clone the project:  

```bash
git clone https://github.com/username/flutter-posts-app.git
cd flutter-posts-app
```

2. Get the dependencies:  

```bash
flutter pub get
```

3. Run the app:  

```bash
flutter run
```

---

## 📱 Screenshots (Optional)  
- Loading screen.  
- Posts list after fetching.  
