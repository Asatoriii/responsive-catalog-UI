# Study Essentials – Responsive Catalog App

## Description
Study Essentials is a Flutter-based product catalog application featuring school and study essentials. It demonstrates responsive layouts, product navigation, and Material 3 light and dark themes.

## Features
- Eight sample products.
- Responsive mobile list layout.
- Two-column tablet grid.
- Three-column desktop grid.
- Product detail screen.
- Light and dark mode toggle.
- Semantic image labels and accessible buttons.

## Responsive Layout

The application uses LayoutBuilder to determine the available screen width.

| Screen Width | Layout |
|---|---|
| Below 600 px | ListView.builder |
| 600–839 px | Two-column GridView.builder |
| 840 px and above | Three-column GridView.builder |


## Screenshots

### Two-Column Grid
![Two Column Grid](screenshots/Two-column Grid.png)

### Three-Column Grid
![Three Column Grid](screenshots/Three-column grid.png)

### Product Details
![Product Details](screenshots/Detail screen.png)

### Dark Mode
![Dark Mode](screenshots/Dark mode.png)

## How to Run

1. Clone the repository.
2. Open the project folder.
3. Run `flutter pub get`.
4. Run `flutter run`.

## Author
Dee Jae S. Gallo

## Project
Responsive Catalog UI – Mobile Programming Laboratory Exercise 02