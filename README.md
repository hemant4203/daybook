# Daybook

A productivity calendar with an offline-first Android app. You list each day's tasks with no clock times, tick them off, and the day is marked complete once a threshold (70-80%) of tasks is done. Unfinished tasks carry over as notes the next day. You also log daily working hours and see growth charts. An Android home-screen widget shows a GitHub-style heatmap of completed days.

## Features

- Plan tomorrow's tasks without fixed times, then tick them off during the day
- Day marked complete at a configurable threshold (70, 75 or 80 percent)
- Yesterday's unfinished tasks show up as carry-over notes
- Calendar view coloured by day status
- Daily working hours, with a 7-day average and a cumulative growth chart
- Offline-first Android app that syncs when online
- Android home-screen widget showing a contribution-style heatmap

## Architecture

```
 Android app (Java)              Desktop app (React + Electron)
 Room (offline cache)            talks to the API directly
 WorkManager (sync)
 Widget (heatmap bitmap)
         \                         /
          \                       /
           +---- HTTPS / JSON ---+
                     |
          Spring Boot REST API (Java 21)
          Controller > Service > Repository > DTO
          Spring Security + JWT (access + refresh)
                     |
                PostgreSQL (Flyway migrations)
```

## Tech stack

| Layer | Choice |
|---|---|
| Backend | Java 21, Spring Boot, Spring Security, Spring Data JPA |
| Database | PostgreSQL, Flyway migrations |
| API docs | springdoc-openapi (Swagger UI) |
| Tests | JUnit 5, Mockito, Spring Boot Test, Testcontainers |
| Packaging | Maven, Docker, docker-compose |
| CI | GitHub Actions |
 Desktop client | React, packaged with Electron |
| Android client | Java, Retrofit, Room, WorkManager, AppWidgetProvider |

## Repository layout

```
daybook/
  README.md
  docs/
    SYSTEM_DESIGN.md      domain rules, data model, API, sync design
    LEARNING_PATH.md      milestones with concepts and explain-it-back questions
  backend/                Spring Boot service (added in milestone 1)
  desktop/                React + Electron app (milestone 7)
  android/                Android app and widget (milestone 8)
```

## Status

- [x] Project plan and design documents
- [ ] M1 Backend scaffold, schema and first tests
- [ ] M2 Tasks, days and carry-over APIs
- [ ] M3 Authentication with JWT
- [ ] M4 Hours, stats and heatmap APIs
- [ ] M5 Sync API
- [ ] M6 Docker, CI and deployment
- [ ] M7 Desktop app (React + Electron)
- [ ] M8 Android app and widget
- [ ] M9 Polish: README screenshots, API docs, demo data
