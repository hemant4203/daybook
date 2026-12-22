# Daybook: Learning Path

The project is built in milestones. Each one adds a working piece, introduces a few concepts, and ends with questions you should be able to answer in your own words. If you can't answer one, stop and ask before moving on. The point is to understand every line well enough to explain it in an interview.

## M0: Setup (your machine, Fedora 44)

**Build:** a working toolchain.
**Concepts:** JDK versus JRE, what Maven does, what a container is.
**Steps:** install OpenJDK 21, Maven, Docker (or Podman) and Git; verify with `java -version`, `mvn -v`, `docker --version`.
**Explain it back:** What is the difference between Maven and Spring Boot? What does `mvn test` actually do?

## M1: Backend scaffold, schema and first tests

**Build:** the Spring Boot project, Flyway migrations for the four tables, JPA entities, repositories, a first repository test.
**Concepts:** project structure, `application.yml`, dependency injection, entities and the persistence context, why migrations beat auto-generated schemas, Testcontainers.
**Explain it back:** What does `@Entity` do? What happens if you change a migration after it has run? Why do tests use a real PostgreSQL container instead of an in-memory database?

## M2: Tasks, days and carry-over

**Build:** task CRUD, the day summary, leftovers and carry-over, the calendar endpoint, with unit tests for every rule.
**Concepts:** the Controller-Service-Repository-DTO layers, validation, global exception handling, `Clock` injection for testable dates, time zones with `java.time`.
**Explain it back:** Why is day status computed instead of stored? Why does the service take a `Clock`? What bug appears if the server uses UTC for "today"?

## M3: Authentication

**Build:** register, login, refresh, logout, with JWT and refresh token rotation.
**Concepts:** hashing versus encryption, stateless authentication, the filter chain, token expiry and rotation, ownership checks.
**Explain it back:** Why store refresh tokens hashed? How do we stop user A from reading user B's tasks? What does the filter chain do on each request?

## M4: Hours, stats and heatmap

**Build:** the hours endpoint, progress series, summary, streak and heatmap.
**Concepts:** aggregation queries, grouping by date, rolling averages, DTO projections.
**Explain it back:** How is the 7-day average computed? How is the streak calculated, and what makes today a special case?

## M5: Sync

**Build:** `GET /sync/changes` and `POST /sync/push`.
**Concepts:** idempotency, last-write-wins, soft deletes, client-generated ids.
**Explain it back:** Why can a push be retried safely? What data can last-write-wins lose, and why is that acceptable here?

## M6: Docker, CI and deployment

**Build:** a Dockerfile, docker-compose, a GitHub Actions workflow, a Render deployment.
**Concepts:** images and containers, environment-based configuration, secrets, continuous integration.
**Explain it back:** What goes in an environment variable and what must never be committed? What does the CI pipeline guarantee?

## M7: Desktop app (React + Electron)

**Build:** day, calendar and progress screens in React, packaged as a Linux desktop app with Electron.
**Concepts:** calling a REST API with tokens, handling expired tokens, CORS, Electron's main and renderer processes, packaging an app.
**Explain it back:** What is CORS and why does it still matter inside Electron? What do the main and renderer processes do? How does the client use the refresh token?

## M8: Android app and widget

**Build:** an offline-first app with Room and WorkManager, and the heatmap widget.
**Concepts:** Android components, local databases, background work, `AppWidgetProvider` and `RemoteViews`, drawing to a `Bitmap`.
**Explain it back:** Where does the widget get its data? How does a task created offline reach the server?

## M9: Polish

**Build:** README screenshots, API docs, demo data, a short architecture write-up.
**Explain it back:** Give a two-minute walkthrough of the project, including one trade-off you accepted.

## Making it yours

When the project is done, add it to your resume only for the parts you can explain without notes. A good test is the explain-it-back questions above, answered out loud with the code closed. Do the same for any other project on your resume that you want to defend in an interview.
