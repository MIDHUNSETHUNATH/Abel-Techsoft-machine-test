
# Product Explorer

A Flutter application to browse products and view detailed product information using the DummyJSON Products API.

## Features

- Fetch products from DummyJSON API.
- Display product image, title, category, price and rating.
- View detailed product information.
- Swipeable product image gallery.
- Display product discount and discounted price.
- Display brand, stock, SKU and availability.
- Loading, empty and error states.
- Retry failed API requests.
- Pull-to-refresh product listing.
- Responsive two-column product grid.

## Tech Stack

- Flutter
- Dart
- Provider
- HTTP
- Repository Pattern
- Flutter Test
- MockClient

## Architecture

Presentation Layer:
- Screens
- Reusable Widgets
- Provider

Data Layer:
- Product Model
- Product Repository
- API Service

## API

Base URL: https://dummyjson.com

Endpoints:
- GET /products?limit=100
- GET /products/{id}

## Setup

1. Clone the repository.

2. Navigate to the project directory.

   cd product_explorer

3. Install dependencies.

   flutter pub get

4. Run the application.

   flutter run

## Run Tests

flutter test

Tests use mocked HTTP responses and do not require live API availability.

## Build APK

flutter build apk --release

## Requirements

- Flutter SDK
- Dart SDK
- Android Studio or Xcode
- Internet connection for live API requests

## Git

Generated build files and local IDE configuration should not be committed.
