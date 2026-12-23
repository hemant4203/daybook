 # Requirements

## Problem statement
Many people start the day without a clear plan, so important work gets
pushed aside by whatever comes up first. Fixed-time schedules break as soon
as unexpected work arrives. Daybook lets a person list the next day's tasks
without clock times, tick them off during the day, and see how much they
have achieved over time. A reminder each morning, a calendar showing
completed days, and progress charts help the person stay consistent.

## Scope
**Must (version 1):** stories 1 to 7.
**Should:** stories 8 and 9.
**Later:** SMS reminders, focus timer, recurring tasks.

## User stories

### 1. Plan tomorrow (Must)
As a user, I want to add tasks for tomorrow without giving times,
so that unexpected work does not break my plan.
- A task has a title and no time field.
- I can add tasks to any future date.
- I can edit or delete a task before its day.

### 2. See today's tasks (Must)
As a user, I want to open the app each morning and see today's task list,
so that I know what to work on.
- Today's tasks are shown first when I open the app.
- Done and not-done tasks are visually distinct.

### 3. Complete tasks (Must)
As a user, I want to mark a task as completed,
so that I can track my progress during the day.
- Ticking a task updates today's completion percentage immediately.
- I can untick a task by mistake.

### 4. Day marked complete (Must)
As a user, I want the day to be marked complete when I finish most of my tasks,
so that I see my achievement without needing to finish everything.
- The threshold is 70, 75 or 80 percent, chosen in settings.
- A day at or above the threshold is marked complete.
- A past day below the threshold is marked missed.
- A day with no tasks is not marked either way.

### 5. Leftovers from yesterday (Must)
As a user, I want to see yesterday's unfinished tasks the next morning,
so that nothing important is forgotten.
- Unfinished tasks from yesterday appear as notes on today.
- I can carry a task to today or leave it behind.
- Carrying a task does not change yesterday's percentage.

### 6. Calendar view (Must)
As a user, I want a calendar where each day shows whether I completed it,
so that I can see my consistency at a glance.
- Complete, missed and empty days have different colours.
- Tapping a day shows its tasks.

### 7. Account and sync (Must)
As a user, I want to log in and use the app on my phone and my laptop,
so that my data is the same on both.
- I can register and log in with email and password.
- A task added on one device appears on the other.
- Another user can never see my tasks.

### 8. Progress and hours (Should)
As a user, I want to log my daily working hours and see a growth chart,
so that I feel motivated by how far I have come.
- I can enter hours (0 to 24) for any past day or today.
- The chart shows hours per day, a 7-day average and a running total.
- The app shows my current streak and this month's completed days.

### 9. Android widget (Should)
As a user, I want a home-screen widget that shows my completed days and
today's progress, so that I see my progress without opening the app.
- The widget shows a grid of recent days, shaded by completion.
- The widget shows a circular progress ring for today's tasks.
- The widget updates after I tick a task.

### 10. Morning reminder (Should)
As a user, I want a notification each morning listing today's tasks,
so that I see my plan before I open the app.
- I can choose the reminder time.
- The notification lists today's tasks, or says none are planned.
- It works without internet.
