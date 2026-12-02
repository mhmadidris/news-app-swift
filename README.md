# News App (iOS)

A native iOS news reader built with **SwiftUI** and the **VIPER** architecture, using the [NewsAPI](https://newsapi.org) REST API.

Browse news by category, pick a source, read its articles, and open the full article in a web view, with search and endless scrolling throughout.

---

## Screenshots

| Splash | Categories | Sources | Search Sources |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/00-splash.png" width="200"> | <img src="docs/screenshots/01-categories.png" width="200"> | <img src="docs/screenshots/02-sources.png" width="200"> | <img src="docs/screenshots/03-sources-search.png" width="200"> |

| Articles | Search Articles | Article Detail | Error State |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/04-articles.png" width="200"> | <img src="docs/screenshots/05-articles-search.png" width="200"> | <img src="docs/screenshots/06-article-detail.png" width="200"> | <img src="docs/screenshots/07-error-state.png" width="200"> |

| Dark Mode |
|:---:|
| <img src="docs/screenshots/08-dark-mode.png" width="200"> |

---

## Features

| # | User story | Implementation |
|---|---|---|
| 1 | List of news categories | 7 fixed NewsAPI categories shown in a 2-column grid |
| 2 | News sources by category | `GET /v2/top-headlines/sources?category=` |
| 3 | News articles by source | `GET /v2/everything?sources=` sorted by newest |
| 4 | Article detail in a web view | `WKWebView` with loading indicator, error/retry and share button |
| 5 | Search sources and articles | Sources: filtered on device by name and description. Articles: server-side `q=` search with a 500 ms debounce |
| 6 | Endless scrolling | Sources: client-side paging (15 per page). Articles: API paging (20 per page) |
| 7 | Positive and negative cases | See [Handled cases](#handled-cases) |

Also included: pull-to-refresh, dark mode, launch screen with an animated splash, and a custom app icon (light, dark and tinted).

---

## Requirements

| Tool | Version |
|---|---|
| Xcode | 26 or later (developed with Xcode 27.1) |
| iOS | 17.6 or later |
| NewsAPI key | Free key from [newsapi.org/register](https://newsapi.org/register) |

No third-party dependencies. The app uses only Apple frameworks (SwiftUI, Observation, Foundation, WebKit).

---

## Installation

### 1. Clone the repository
```bash
git clone https://github.com/mhmadidris/news-app-swift.git
cd news-app-swift
```

### 2. Add your NewsAPI key
The API key is not stored in the repository. Create your own config file from the example:
```bash
cp Secrets.example.xcconfig Secrets.xcconfig
```
Open `Secrets.xcconfig` and set your key (no quotes, no spaces at the end):
```
NEWS_API_KEY = your_api_key_here
```
`Secrets.xcconfig` is listed in `.gitignore`, so your key is never committed.

### 3. Open and run
1. Open `news-app-swift.xcodeproj` in Xcode.
2. Select the `news-app-swift` scheme and an iPhone simulator.
3. Press **⌘R** to build and run.

### How the API key reaches the app
```
Secrets.xcconfig ──▶ Build setting $(NEWS_API_KEY) ──▶ Info.plist ──▶ AppConfig.newsAPIKey ──▶ X-Api-Key header
```

### Troubleshooting

| Problem | Fix |
|---|---|
| App shows "API key tidak valid atau belum diisi" | `Secrets.xcconfig` is missing or empty. Repeat step 2, then clean build (**⇧⌘K**) and run again. |
| Key is set but still rejected | Check the key on your NewsAPI dashboard and make sure there are no quotes or spaces around it. |
| `Secrets.xcconfig` not found when building | The file must be in the project root, next to `news-app-swift.xcodeproj`. |
| Old icon or launch screen still shown | Delete the app from the simulator and run again (iOS caches both). |

---

## How to use

1. **Choose a category** on the *Discover* screen (Business, Technology, Sports, …).
2. **Choose a news source.** Scroll down to load more, or use the search bar to filter by name.
3. **Browse articles** from that source. Scroll down to load more, type in the search bar to search, or pull down to refresh.
4. **Tap an article** to read it in the in-app browser. Use the share button to send the link.

---

## Architecture: VIPER

Each screen is a VIPER module:

```
View ──(user action)──▶ Presenter ──▶ Interactor ──▶ APIClient ──▶ newsapi.org
 ▲                         │
 └─────(state change)──────┘
                           └──▶ Router ──▶ next module
```

| Layer | Responsibility |
|---|---|
| **View** | SwiftUI view. Renders the presenter's state and forwards user actions. No business logic. |
| **Interactor** | Business logic and data fetching. Defined behind a protocol so it can be mocked in tests. |
| **Presenter** | `@Observable` screen state (`loading`, `loaded`, `empty`, `error`), pagination and search logic. |
| **Entity** | `Decodable` models (`NewsCategory`, `Source`, `Article`). |
| **Router** | Builds the module (`createModule`) and creates the destination for navigation. |

Design notes:
- **ArticleDetail** has no Interactor because it fetches no data. It only loads the article URL in a web view.
- **Sources** uses client-side paging because NewsAPI's `/sources` endpoint returns every source at once and has no pagination.

### Project structure
```
news-app-swift/
├── App/                    App entry point, RootView, SplashView
├── Core/
│   ├── Network/            APIClient, NewsEndpoint, NetworkError, AppConfig
│   └── Components/         ViewState, ErrorStateView
├── Modules/
│   ├── Categories/         Entity · Interactor · Presenter · Router · View
│   ├── Sources/            Entity · Interactor · Presenter · Router · View
│   ├── Articles/           Entity · Interactor · Presenter · Router · View
│   └── ArticleDetail/      Presenter · Router · View
└── Resources/              Assets (app icon, launch logo, colors)
```

---

## Handled cases

| Case | Behaviour |
|---|---|
| ✅ Data loaded | List is shown, with more items loaded on scroll |
| ✅ Pull to refresh | Reloads the current list |
| ⚠️ Loading | Progress indicator, plus a footer spinner while loading more |
| ⚠️ Empty result | Empty-state message |
| ⚠️ Search with no match | "No Results" state for the search term |
| ❌ No internet connection | Error message with a **Coba Lagi** (retry) button |
| ❌ Missing or invalid API key | Clear message that the key is invalid or missing |
| ❌ Rate limit reached (HTTP 429) | Message asking the user to try again later |
| ❌ Error while loading the next page | Already-loaded articles stay on screen, with a **Muat Ulang** (reload) button in the footer |
| ❌ Web page fails to load | Error state with retry in the article detail |
| ❌ Invalid article URL | "URL Tidak Valid" state |
| ℹ️ Removed articles (`[Removed]`) | Filtered out |
| ℹ️ Duplicate articles across pages | De-duplicated by URL |
| ℹ️ Typing quickly in search | Debounced, and outdated responses are ignored |

---

## NewsAPI limitations

- The free **Developer** plan returns at most **100 results** for `/v2/everything`. The app stops paging at that limit and treats NewsAPI's `maximumResultsReached` response as "no more data" instead of an error.
- The `/v2/top-headlines/sources` endpoint has no pagination, so paging and search for sources run on the device.
- The free plan is intended for development only.

---

## Author

Muhammad Idris: [github.com/mhmadidris](https://github.com/mhmadidris)
