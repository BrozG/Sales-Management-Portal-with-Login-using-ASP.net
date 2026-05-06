# Architecture Walkthrough

## Project Structure
- UI pages live in .aspx files.
- Server logic is in .aspx.cs code-behind files.
- Shared layout is in [Sales Management Portal/MainMaster.master](Sales%20Management%20Portal/MainMaster.master).
- Shared styles are in [Sales Management Portal/Content](Sales%20Management%20Portal/Content).

## Web Forms Pattern
- Each page is split into markup (.aspx) and logic (.aspx.cs).
- Events like button clicks are handled in code-behind.
- Page_Load runs every request; most pages check the session there.

## Authentication and Session
- Login sets `Session["IsAuth"]`, `Session["username"]`, and `Session["role"]`.
- Pages redirect to Login if session is missing.
- This is a simple session-based model (no JWTs or OAuth).

Key files:
- [Sales Management Portal/Login.aspx](Sales%20Management%20Portal/Login.aspx)
- [Sales Management Portal/Login.aspx.cs](Sales%20Management%20Portal/Login.aspx.cs)

## Master Page Layout
- [Sales Management Portal/MainMaster.master](Sales%20Management%20Portal/MainMaster.master) provides the navbar and scripts.
- Individual pages inject content into the master page via ContentPlaceHolder controls.

## Data Access
- Two patterns exist in this project:
  1. `SqlDataSource` for grids (simple CRUD)
  2. ADO.NET `SqlConnection` and `SqlCommand` for inserts and select logic

This is classic Web Forms style and is common in legacy enterprise apps.

## Database Mapping
Tables created by the setup script:
- `Users_Table` -> used by login and user management pages
- `OppType_Table` -> lookup table for opportunity types
- `Client_Table` -> client/opportunity records
- `Proposal_Table` -> proposals and pre-project pipeline
- `Project_Table` -> accepted proposals
- `Announcement_table` -> daily messages

Helper functions:
- `fn_getType` -> maps opportunity type IDs to names
- `fn_getUserName` -> maps manager ID to name

## Key Pages and What They Do
- [Sales Management Portal/Home.aspx](Sales%20Management%20Portal/Home.aspx)
  - Greeting, role label, announcements, and dashboard links.
- [Sales Management Portal/CreateClient.aspx](Sales%20Management%20Portal/CreateClient.aspx)
  - Create and list client/opportunity data.
- [Sales Management Portal/Proposals.aspx](Sales%20Management%20Portal/Proposals.aspx)
  - Create proposals. Accepting a proposal inserts a project.
- [Sales Management Portal/Projects.aspx](Sales%20Management%20Portal/Projects.aspx)
  - Lists projects for the current manager or sales user.
- [Sales Management Portal/CreateSales.aspx](Sales%20Management%20Portal/CreateSales.aspx)
  - Add and maintain sales users.
- [Sales Management Portal/CreateManager.aspx](Sales%20Management%20Portal/CreateManager.aspx)
  - Add and maintain manager users.
- [Sales Management Portal/OppType.aspx](Sales%20Management%20Portal/OppType.aspx)
  - Manage opportunity types.
- [Sales Management Portal/Comments.aspx](Sales%20Management%20Portal/Comments.aspx)
  - Publish daily sales announcements.

## Current Customizations
- Time-based greeting, role label, and current date on Home.
- A dashboard section with navigation cards.
- Updated hero typography and background styling.

## Known Limitations
- Some SQL queries are not parameterized.
- Error handling is minimal in code-behind.
- Session-based auth is simple and not hardened.

## Recommended Next Improvements
- Use parameterized queries everywhere.
- Add a repository or service layer for data access.
- Add server-side validation and logging.
- Add role-based authorization checks per page.
