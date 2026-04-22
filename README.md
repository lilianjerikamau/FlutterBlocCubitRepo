
# Clean Flutter App (BLoC + Cubit + API + Tests)

## Overview

This Flutter application demonstrates a production-ready architecture using:

- Clean Architecture principles
- BLoC for complex state management
- Cubit for simple state management
- API abstraction layer
- Fully testable structure (unit, BLoC, widget tests)

The goal of this project is to reflect real-world Flutter engineering practices used in scalable production systems.

---

## Architecture Overview

The app follows Clean Architecture with clear separation of concerns:

```

Presentation Layer (UI: Widgets, Pages)
↓
Business Logic Layer (BLoC / Cubit)
↓
Domain Layer (Abstractions / Contracts)
↓
Data Layer (API Implementations)

```

### Core Principle

The UI and business logic depend only on abstractions, not concrete implementations.

This ensures:
- High testability
- Easy scalability
- Easy swapping of dependencies (real API ↔ fake API)

---

## Project Structure

```

lib/
├── core/
│   └── api/
│       ├── api_service.dart          # Abstract contract (Domain layer)
│       └── api_service_impl.dart     # Real API implementation (Data layer)
│
├── features/
│   ├── posts/
│   │   ├── bloc/
│   │   │   ├── posts_bloc.dart
│   │   │   ├── posts_event.dart
│   │   │   └── posts_state.dart
│   │   └── posts_page.dart
│   │
│   ├── timer/
│   │   ├── cubit/
│   │   │   └── timer_cubit.dart
│   │   └── timer_page.dart
│
├── main.dart

```
```

test/
├── unit/
│   └── timer_cubit_test.dart
│
├── bloc/
│   └── posts_bloc_test.dart
│
└── widget/
└── posts_page_test.dart

```

---

## Features

# 1. Posts Feature (BLoC)

This feature demonstrates event-driven state management using BLoC.

### Responsibilities

- Fetch posts from API
- Manage loading, success, and error states
- Separate UI from business logic

---

### State Flow

```

UI → Event → BLoC → API → Response → State → UI

```

---

### States

- PostsInitial
- PostsLoading
- PostsSuccess
- PostsError

---

### Why BLoC is used

- Suitable for async workflows
- Explicit event → state mapping
- Scalable for complex business logic

---

# 2. Timer Feature (Cubit)

This feature demonstrates simple state management using Cubit.

---

### Responsibilities

The TimerCubit manages:

- Starting a timer
- Stopping a timer
- Resetting a timer
- Emitting updated seconds every second

---

### State Structure

```

class TimerState {
final int seconds;
final bool running;
}

```

---

### Cubit Flow

```

User Action → Cubit Method → State Emission → UI Rebuild

```

---

### Why Cubit is used here

- Simple linear logic
- No need for events
- Lightweight and clean
- Less boilerplate than BLoC

---

### Lifecycle Handling

The timer is properly disposed to avoid memory leaks:

- Timer is cancelled in `stop()`
- Timer is cancelled in `reset()`
- Timer is cancelled in `close()`

---

# 3. API Layer

The API layer is fully abstracted.

---

### Contract (Domain Layer)

```

abstract class ApiService {
Future<List<String>> fetchPosts();
}

```

---

### Implementation (Data Layer)

- Handles real API logic
- Can be swapped without affecting business logic

---

### Example API Used

```

[https://jsonplaceholder.typicode.com/posts](https://jsonplaceholder.typicode.com/posts)

```

Response format:

```

[
{
"userId": 1,
"id": 1,
"title": "sample title",
"body": "sample body"
}
]

```

Only the `title` field is used.

---

## State Management Strategy

This project uses both Cubit and BLoC:

| Feature | Approach | Reason |
|--------|----------|--------|
| Timer | Cubit | Simple state |
| Posts | BLoC | Async event-driven logic |

---

## Design Patterns Used

### 1. Dependency Inversion
BLoC depends on ApiService abstraction instead of concrete implementation.

---

### 2. Separation of Concerns
- UI only renders state
- BLoC handles logic
- API handles data fetching

---

### 3. Test Doubles
Fake implementations are used in testing to isolate logic.

---

## Testing Strategy

This project follows the testing pyramid:

```

```
    UI Tests (Widget)
  ----------------------
    BLoC Tests (Logic)
--------------------------
    Unit Tests (Core Logic)
```

```

---

# 1. Unit Tests

Used for testing isolated logic such as:

- Cubit state changes
- API service behavior

Example:
- Timer increments
- Timer reset logic

---

# 2. BLoC Tests

Used for testing event → state flow:

- FetchPosts event
- Loading → Success transitions
- Error handling

---

# 3. Widget Tests

Used for testing UI:

- Button rendering
- UI reacts to state changes
- User interactions

---

## Running the Project

### Install dependencies

```

flutter pub get

```

---

### Run application

```

flutter run

```

---

### Run tests

```

flutter test

```

---

## Key Learning Outcomes

This project demonstrates:

- Clean Architecture in Flutter
- Proper separation of UI, logic, and data layers
- BLoC pattern for complex workflows
- Cubit for simple state management
- API abstraction and dependency inversion
- Fully testable architecture
- Scalable folder structure

---

## Why This Architecture

This structure ensures:

- Easy testing without real APIs
- Easy maintenance as project grows
- Clear responsibility separation
- Flexibility to replace components independently

---

## Future Improvements

- Add dependency injection using get_it
- Replace fake API with mocktail in tests
- Add offline caching (Hive / Drift)
- Add pagination support
- Add authentication layer
- Add integration tests
- Add CI/CD pipeline using GitHub Actions

---

## Architecture Summary

- UI is reactive only
- BLoC handles business logic
- Cubit handles simple state
- API is abstracted via contracts
- Everything is testable and scalable

---

## Author Notes

This project is designed as a production-ready Flutter architecture example suitable for senior-level interview discussions. It focuses on maintainability, scalability, and testability rather than simple UI implementation.
```
