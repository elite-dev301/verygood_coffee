# Very Good Coffee App

A Flutter application that allows users to discover and save their favorite coffee images using the [Coffee API](https://coffee.alexflipnote.dev).

## Features

- **Random Coffee Images**: Load beautiful coffee images from the Coffee API
- **Save Favorites**: Save your favorite coffee images locally for offline access
- **Gallery View**: Browse all your saved coffee images in a grid layout
- **Full-Screen Viewing**: Tap on saved images to view them in full-screen with zoom functionality
- **Offline Support**: Access saved images even without internet connection
- **Error Handling**: Comprehensive error handling for network and storage operations

## Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

### Key Architectural Decisions

1. **BLoC Pattern**: Used for state management to separate business logic from UI
2. **Dependency Injection**: Get_it for clean dependency management
3. **Repository Pattern**: Abstracts data sources and provides clean API
4. **Use Cases**: Encapsulate business logic for better testability
5. **Either Type**: Custom implementation for functional error handling

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/elite-dev301/verygood_coffee.git
   cd very_good_coffee_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Running Tests

**All tests:**
```bash
flutter test
```

## Technical Implementation

### State Management
The app uses **BLoC (Business Logic Component)** pattern for state management:

- `CoffeeBloc`: Manages coffee image loading, saving, and retrieval
- Clear separation between events, states, and business logic
- Reactive UI updates based on state changes

### Data Persistence
Local storage implementation:

- Images downloaded and stored in app documents directory
- Metadata stored in JSON format for quick retrieval
- Automatic cleanup of orphaned files
- Sorted by save date (newest first)

### Network Layer
- HTTP client for API communication
- Cached network images for better performance
- Proper error handling for network failures
- Timeout handling and retry logic

### Error Handling
Comprehensive error handling strategy:

- Network failures (connection issues, API errors)
- Local storage failures (permission issues, disk space)
- Image loading failures with fallback UI
- User-friendly error messages

## API Integration

The app integrates with the Coffee API:
- **Endpoint**: `https://coffee.alexflipnote.dev/random.json`
- **Response Format**: `{"file": "https://coffee.alexflipnote.dev/image_url.jpg"}`
- **Method**: GET
- **Rate Limiting**: Respectful usage with appropriate delays

## Testing Strategy

### Unit Tests
- Repository implementations
- Use case business logic
- BLoC state management
- Data model serialization

### Widget Tests
- UI component behavior
- User interaction handling
- State-dependent rendering
- Error state displays

### Key Test Files
- `coffee_bloc_test.dart`: Tests all BLoC functionality
- `coffee_repository_impl_test.dart`: Tests repository implementation
- `coffee_image_widget_test.dart`: Tests widget behavior

## Performance Considerations

1. **Image Caching**: Uses `cached_network_image` for efficient image loading
2. **Lazy Loading**: Images loaded on demand in gallery view
3. **Memory Management**: Proper disposal of resources and streams
4. **File Management**: Efficient local storage with metadata indexing

## Security & Privacy

- No user data collection
- Local storage only
- No external analytics or tracking
- Secure HTTP connections only

## Code Quality

The project maintains high code quality through:

- **Linting**: Uses `flutter_lints` for consistent code style
- **Type Safety**: Strict null safety enabled
- **Documentation**: Comprehensive code documentation
- **Testing**: High test coverage for critical functionality
- **Architecture**: Clean, maintainable code structure

## Dependencies

### Core Dependencies
- `flutter_bloc`: State management
- `equatable`: Value equality comparisons
- `http`: Network requests
- `path_provider`: File system access
- `cached_network_image`: Image caching
- `get_it`: Dependency injection

### Development Dependencies
- `flutter_test`: Testing framework
- `bloc_test`: BLoC testing utilities
- `mocktail`: Mocking framework
- `flutter_lints`: Code linting
