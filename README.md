# Movie App Pro

A professional Flutter movie application built with GetX and TMDB API.

## Features

* Trending Movies
* Movie Detail Screen
* Search Movies
* Pagination (Infinite Scroll)
* Favorites
* Watchlist
* Dark Mode
* YouTube Trailer Integration
* Shimmer Loading
* Error Handling
* Local Storage with GetStorage

## Architecture

UI
 ↓
Controller (GetX)
 ↓
Repository
 ↓
Datasource
 ↓
TMDB API / Local Storage

## Folder Structure

lib/
├── core/
├── data/
│   ├── datasource/
│   ├── models/
│   └── repositories/
├── modules/
│   ├── home/
│   ├── search/
│   ├── movie_detail/
│   ├── favorite/
│   └── watchlist/
└── routes/

## Tech Stack

* Flutter
* GetX
* Dio
* GetStorage
* TMDB API
* CachedNetworkImage
* url_launcher
* shimmer

## Screenshots

| Home                   | Detail                   |
| ---------------------- | ------------------------ |
| ![alt text](image.png) | ![alt text](image-2.png) |

| Watchlist                | Dark Mode                |
| ----------------------   | ------------------------ |
| ![alt text](image-5.png) | ![alt text](image-4.png) |

| Search                   | Favorites                |
| ---------- ------------- | ------------------------ |
| ![alt text](image-1.png) | ![alt text](image-3.png) |

## Installation

1. Clone repository

```bash
git clone https://github.com/sovathyut45-coder/movie_app_pro.git
```

2. Install dependencies

```bash
flutter pub get
```

3. Run application

```bash
flutter run
```

## API

This project uses The Movie Database (TMDB) API.

## Author

Phai Sovathyut
Flutter Developer

