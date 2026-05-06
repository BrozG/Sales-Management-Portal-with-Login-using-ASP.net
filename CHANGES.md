# Change Log and Ownership Checklist

## Changes Already Made
- Added time-based greeting, role label, and date on Home.
- Added a visible dashboard section with module links.
- Refreshed landing page typography and hero styling.
- Added detailed documentation for setup, architecture, and interview prep.

## Ownership Checklist (Pick 3-6)
- Update branding text in [Sales Management Portal/MainMaster.master](Sales%20Management%20Portal/MainMaster.master).
- Replace the hero background image in [Sales Management Portal/Images](Sales%20Management%20Portal/Images).
- Add a new report page (for example: Total proposals by status).
- Add input validation on forms (server-side required checks).
- Add a summary panel on Home (counts for Clients, Proposals, Projects).
- Add a new `Notes` section for sales updates.

## Suggested Small Feature (Easy)
Add a Home summary panel that shows:
- Total clients
- Total proposals
- Total projects

This can be done by adding three SQL COUNT queries on Home and rendering the values near the dashboard cards.

## UI/UX Improvements
- Replace the marquee announcements with a modern banner.
- Add icons to each dashboard card.
- Tweak colors in [Sales Management Portal/Content/landing-page.css](Sales%20Management%20Portal/Content/landing-page.css).

## Data and Security Improvements
- Parameterize all SQL queries.
- Add role checks inside each page to prevent unauthorized access.
- Add logging for failed login attempts.

## Resume-Ready Summary
I customized an ASP.NET Web Forms sales portal by improving its UI, adding a dashboard, and documenting setup, architecture, and interview preparation. The project demonstrates Web Forms patterns, SQL Server integration, and real-world CRUD workflows.
