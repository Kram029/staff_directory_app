# Staff Directory App — API Integration and Testing

A simple Flutter app built for the **API Integration and Testing Activity**.
It fetches user data from the JSONPlaceholder Users API and displays it
in a list, with loading, error, and empty states.

- **API used:** `https://jsonplaceholder.typicode.com/users`
- **Method:** GET
- **Package:** `http`

## Project structure

```
lib/
 ├── main.dart
 ├── models/
 │    └── user_model.dart
 ├── services/
 │    └── api_service.dart
 └── screens/
      └── users_screen.dart
test/
 └── user_model_test.dart
```

## How to run this project

1. Make sure Flutter SDK is installed (`flutter doctor` should pass).
2. Open this folder in VS Code or Android Studio.
3. Install dependencies:
   ```
   flutter pub get
   ```
4. Run the app on an emulator or physical device:
   ```
   flutter run
   ```
5. Run the unit test:
   ```
   flutter test
   ```

## Testing the error handling (Part F / Part G)

The AppBar has two icons:
- **Refresh icon** — reloads the real API data (pull-to-refresh also works).
- **Bug icon** — intentionally calls a broken URL
  (`https://jsonplaceholder.typicode.com/wrong-endpoint`) so you can take a
  screenshot proving the app shows an error message instead of crashing.

## Testing with Postman first

Before running the Flutter app, test the endpoint in Postman:
1. New request → GET → `https://jsonplaceholder.typicode.com/users`
2. Click **Send**.
3. Confirm status code `200 OK` and a JSON array of 10 user objects.
4. Take the required screenshot (URL, method, status code, JSON body) for
   Part B of the submission.

## Notes for the submission document

Use the code in `lib/models/user_model.dart`, `lib/services/api_service.dart`,
and `lib/screens/users_screen.dart` for the "Code Explanation" section of the
submission template. Screenshots (Postman, app running, error state, and
`flutter test` output) must be taken by you on your own machine/emulator
since they show your actual environment.
