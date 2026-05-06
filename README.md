# Sales Management Portal

An ASP.NET Web Forms application for managing a sales workflow with role-based access for admins, managers, and sales users. The portal includes login, dashboard pages, CRUD screens, project and proposal tracking, opportunity types, and daily announcements.

## Highlights

- Session-based authentication with role-aware page access.
- Master-page layout for shared navigation and styling.
- CRUD screens for clients, managers, sales users, projects, proposals, opportunity types, and comments.
- SQL Server-backed data access with ADO.NET.
- Bootstrap and custom CSS for the UI.

## Tech Stack

- ASP.NET Web Forms on .NET Framework
- C# code-behind
- SQL Server
- ADO.NET
- JavaScript, jQuery, and Bootstrap

## Project Structure

- `Login.aspx` and `Login.aspx.cs` handle authentication.
- `Home.aspx` shows the main dashboard and announcements.
- `CreateClient.aspx`, `CreateSales.aspx`, `CreateManager.aspx`, `Projects.aspx`, `Proposals.aspx`, `OppType.aspx`, and `Comments.aspx` cover the main workflows.
- `MainMaster.master` contains the shared site layout.
- `Content/`, `Scripts/`, and `Images/` hold the static assets.

## Setup

1. Open the project in Visual Studio.
2. Create the database and tables using [SETUP.md](SETUP.md).
3. Update the connection string in `web.config`.
4. Set `Login.aspx` as the start page if needed.
5. Run the site with F5.

## Demo Credentials

The setup script creates sample accounts for local testing.

- Admin: `admin` / `admin@123`
- Manager: `manager1` / `manager123`
- Sales: `sales1` / `sales123`

## Documentation

- [SETUP.md](SETUP.md) for database and run steps
- [ARCHITECTURE.md](ARCHITECTURE.md) for the code structure
- [INTERVIEW.md](INTERVIEW.md) for interview notes
- [CHANGES.md](CHANGES.md) for customization notes

## Notes Before Publishing

- Do not commit real production connection strings or credentials.
- Keep build output and Visual Studio user files out of Git; the included `.gitignore` handles the common cases.
- The project is a Web Forms codebase, so the `.aspx` markup and `.aspx.cs` code-behind files should stay paired.

## About This Version

This copy was cleaned up to present well on GitHub and make the setup path easier for reviewers and interviewers.
