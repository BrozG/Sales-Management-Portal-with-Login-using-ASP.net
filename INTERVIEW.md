# Interview Prep Guide

## One-Minute Pitch
This is a role-based ASP.NET Web Forms portal for sales operations. It includes login, role-aware screens, CRUD workflows for clients, proposals, projects, and user management, and daily announcements. I customized the home experience and UI polish, then documented the setup so it can run locally with SQL Server.

## What I Personally Did
- Customized Home page greeting, role label, and dashboard layout.
- Updated landing page styles for a cleaner look.
- Documented setup steps and database creation.
- Validated the end-to-end flow: login -> home -> CRUD pages.

## What the App Demonstrates
- ASP.NET Web Forms with code-behind logic.
- ADO.NET data access with SQL Server.
- Session-based authentication and role-aware routing.
- Master page layout for shared UI.

## How to Explain the Flow
1. User logs in on `Login.aspx`.
2. Session values are set (`IsAuth`, `username`, `role`).
3. Home page reads session values and shows announcements.
4. Users go to CRUD pages to manage data.
5. Proposals can become projects when accepted.

## Common Questions and Short Answers
- Q: Why Web Forms?
  - A: It is fast for internal CRUD portals and common in legacy enterprise apps.

- Q: How is authentication handled?
  - A: Session variables store identity and role after login, and each page checks session before loading.

- Q: How does data access work?
  - A: ADO.NET with `SqlConnection` and `SqlCommand`, plus `SqlDataSource` for grid views.

- Q: What would you improve?
  - A: Parameterize all SQL, add a data layer, and improve validation and logging.

- Q: How do you ensure the UI is consistent?
  - A: Master page handles layout and shared assets, pages only inject content.

## Demo Script (2-3 Minutes)
1. Login as `admin`.
2. Show the Home dashboard.
3. Add a new manager and sales user.
4. Create an opportunity type.
5. Add a proposal and accept it to create a project.
6. Show the project list.

## Attribution Note
This project is based on an existing Web Forms codebase. My work focuses on customization, setup, and documentation improvements.
