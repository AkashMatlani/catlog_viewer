# Catalog Viewer

A Flutter app demonstrating a **catalog of items** with list, search, detail, favorites and local persistence.
Built with **Bloc/Clean Architecture**, **custom fonts**, **theming** and **card-based UI**.

---

## 1. Clone the repository

```bash
git clone https://github.com/AkashMatlani/catlog_viewer
cd catlog_viewer
```

---

## 2. Install dependencies

```bash
flutter pub get
```

---

## 3. Run the app

```bash
flutter run
```

> The app runs on **Android, iOS, or Web** without additional setup.

---

## 4. Features Implemented

4.1 **List View**

* Displays all catalog items in a **card-based layout**.
* Shows `title`, `category`, `price`, `rating` and an icon image.

4.2 **Search**

* Case-insensitive search by `title`.
* Rounded search bar integrated at the top.

4.3 **Detail Page**

* Tap an item to see full details.
* Card-based banner with **opacity background**.
* Favorite toggle button synced with Cubit.

4.4 **Favorites**

* Toggle favorite on **list or detail pages**.
* Favorites persist across app restarts using **SharedPreferences**.


4.5 **Theming & Fonts**

* **Custom Poppins font** applied globally.
* Material 3 theme with **centered AppBar titles**.


4.6 **Unit Test**

* Test for `CatalogCubit` toggleFavorite logic and state updates.

---

## 5. Design Choices / Trade-offs

5.1 **Architecture**

* Used **Clean Architecture + Bloc/Cubit** for separation of concerns.
* `LocalDataSource` provides static JSON items.
* `CatalogRepository` abstracts data fetching logic.

5.2 **UI Design**

* Chose **card-based layout** for modern look.
* Rounded search bar and centered AppBar improve readability.

5.3 **Persistence**

* Favorites stored using **SharedPreferences** for simplicity.
* Trade-off: For large datasets or real backend, would use Hive / SQLite instead.

5.4 **Font & Theming**

* Custom **Poppins font** improves visual hierarchy.
* ThemeData applied globally for consistency across screens.

5.5 **Navigation & Provider**

* Used `BlocProvider.value` when navigating to **DetailPage** to reuse Cubit instance.
* Trade-off: Using a new Cubit per page would break favorite sync, so single shared instance is preferred.

---

## 6. Folder Structure

```text
lib/
 ├─ theme/app_theme.dart
 │   
 ├─ features/
 │    └─ catalog/
 │         ├─ data/
 │         │    ├─ datasource/local_data_source.dart
 │         │    └─ repository/catalog_repository_impl.dart
 │         ├─ domain/
 │         │    ├─ entities/item.dart
 │         │    └─ usecases/get_items.dart
 │         └─ presentation/
 │              ├─ cubit/catalog_cubit.dart
 │              ├─ pages/catalog_page.dart
 │              ├─ pages/detail_page.dart
 │              
 └─ main.dart
```

---

## 7. Packages Used

* `flutter_bloc` — state management
* `shared_preferences` — local persistence for favorites
* `flutter_launcher_icons` — app logo customization

---

## 📸 Screenshots

<p align="center">
  <img src="assets/screenshots/categories_list.jpeg" alt="Categories List" width="180" height="350"/>
  <img src="assets/screenshots/category_detail.jpeg" alt="Category Detail" width="180" height="350"/>
  <img src="assets/screenshots/category_like.jpeg" alt="Category Like" width="180" height="350"/>
  <img src="assets/screenshots/category_like_detail_page.jpeg"  alt="Category Like Detail Page" width="180" height="350"/>
</p>

---
