# College TechFest Website

A team project for planning, promoting, and managing a college technical fest. The website can publish fest information, showcase events, accept participant registrations, and help organizers manage events, venues, volunteers, and announcements.

## 1. Project objectives

- Publish fest details, dates, venue, schedule, and contact information.
- Display technical and non-technical events with rules and prizes.
- Allow students to register for events.
- Give organizers a structured way to manage events and registrations.
- Provide an admin area for announcements and operational updates.
- Make the website responsive and accessible on mobile and desktop.

## 2. Suggested modules

1. **Home** — fest name, theme, dates, hero banner, highlights, and registration call-to-action.
2. **About** — fest overview, objectives, organizing college/department, and FAQs.
3. **Events** — event categories, event details, rules, team size, fees, prizes, and deadlines.
4. **Registration** — participant details, team details, event selection, and registration confirmation.
5. **Schedule** — date-wise event timetable and venue.
6. **Gallery** — photos and videos from previous editions or current fest.
7. **Sponsors** — sponsor logos, names, and links.
8. **Contact** — organizer contacts, map/location, and contact form.
9. **Admin dashboard** — manage events, venues, registrations, announcements, volunteers, and basic reports.

## 3. Team task breakdown

Assign one owner to each task and track the status in your team's GitHub Project board.

### Phase A — Planning and GitHub setup
- [ ] Confirm fest name, theme, dates, venue, audience, and project scope.
- [ ] Identify user roles: visitor, participant, volunteer, and administrator.
- [ ] Gather content: event descriptions, rules, prizes, FAQs, sponsor details, and contacts.
- [ ] Create GitHub repository and add all team members as collaborators.
- [ ] Create GitHub Project board with Backlog, To Do, In Progress, Review, and Done.
- [ ] Create issues from this task list and assign owners.
- [ ] Agree on branch naming, commit messages, and pull-request review rules.
- [ ] Create a simple sitemap and wireframes.

### Phase B — UI/UX design
- [ ] Define colors, typography, spacing, buttons, and reusable components.
- [ ] Design desktop and mobile home pages.
- [ ] Design About, Events listing, and Event details pages.
- [ ] Design registration form and success/error states.
- [ ] Design schedule, gallery, sponsors, and contact pages.
- [ ] Design admin dashboard screens.
- [ ] Review designs with the team and incorporate feedback.

### Phase C — Frontend development
- [ ] Set up the frontend project and folder structure.
- [ ] Build shared header, navigation, footer, and responsive layout.
- [ ] Build the home page and fest highlights.
- [ ] Build About and FAQ sections.
- [ ] Build event cards, filters/categories, and event detail pages.
- [ ] Build registration form with client-side validation.
- [ ] Build schedule and venue display.
- [ ] Build gallery and sponsors sections.
- [ ] Build contact form and confirmation state.
- [ ] Add loading, empty, and error states.
- [ ] Check keyboard navigation, contrast, and mobile responsiveness.

### Phase D — Database and backend
- [ ] Install MySQL and create the database using `database.sql`.
- [ ] Configure backend database connection using environment variables.
- [ ] Implement event listing and event detail APIs/routes.
- [ ] Implement participant registration with server-side validation.
- [ ] Prevent duplicate registration for the same participant/event.
- [ ] Implement admin authentication and role checks.
- [ ] Implement create/update/delete operations for events and venues.
- [ ] Implement registration management and CSV export.
- [ ] Implement announcements and contact-message storage.
- [ ] Use prepared statements and validate all incoming data.
- [ ] Never store plaintext passwords; use a secure password-hashing function.
- [ ] Add database backups and basic error logging.

### Phase E — Integration and testing
- [ ] Connect frontend pages to backend endpoints.
- [ ] Test successful and invalid registration submissions.
- [ ] Test duplicate registration handling.
- [ ] Test admin-only routes with and without authentication.
- [ ] Test event creation, editing, and deletion.
- [ ] Test mobile, tablet, and desktop layouts.
- [ ] Test form labels, keyboard use, and accessible error messages.
- [ ] Test empty database and no-results states.
- [ ] Review security: SQL injection, XSS, CSRF, authorization, and secret handling.
- [ ] Fix bugs and get a final team review.

### Phase F — Deployment and handover
- [ ] Choose hosting for frontend, backend, and MySQL.
- [ ] Configure production environment variables and HTTPS.
- [ ] Import the production database schema.
- [ ] Add initial admin account securely (do not commit credentials).
- [ ] Test the live website and registration flow.
- [ ] Add screenshots and setup instructions to the README.
- [ ] Record known limitations and future improvements.
- [ ] Prepare project demo and presentation.

## 4. Suggested GitHub issues

Use these as issue titles:
- `docs: define requirements and sitemap`
- `design: create responsive website wireframes`
- `feat: build responsive navigation and footer`
- `feat: build home and about pages`
- `feat: build event listing and detail pages`
- `feat: build participant registration form`
- `feat: build fest schedule page`
- `feat: build gallery and sponsors pages`
- `feat: build contact form`
- `db: create MySQL schema and seed data`
- `api: implement event endpoints`
- `api: implement registration endpoint`
- `feat: implement admin authentication`
- `feat: build admin event management`
- `feat: build registration management`
- `test: add validation and integration tests`
- `docs: add deployment and demo instructions`

## 5. Database setup

The included `database.sql` creates a MySQL database named `college_techfest` with tables for users, venues, events, participants, teams, registrations, team members, volunteers, assignments, sponsors, announcements, and contact messages. It also inserts a few example venues and events.

### Import using MySQL command line

```bash
mysql -u root -p < database.sql
```

Or open MySQL Workbench, choose **Server → Data Import**, select `database.sql`, and run the import.

### Configure your application

Create a local `.env` file (do not commit it) and set values appropriate to your backend:

```env
DB_HOST=localhost
DB_PORT=3306
DB_NAME=college_techfest
DB_USER=root
DB_PASSWORD=your_local_password
```

The schema is backend-independent. Connect to it using your chosen backend (for example, Java/JDBC, PHP, Python, or Node.js). Use parameterized queries/prepared statements.

## 6. Suggested repository structure

```text
college-techfest-website/
├── README.md
├── TASKS.md
├── database.sql
├── .gitignore
├── frontend/          # UI application
├── backend/           # API/server application
├── docs/              # wireframes, diagrams, meeting notes
└── assets/            # approved images and logos
```

## 7. Recommended milestones

| Milestone | Deliverable |
|---|---|
| M1 — Requirements | Scope, sitemap, task board |
| M2 — Design | Approved desktop/mobile wireframes |
| M3 — Frontend | All public pages implemented |
| M4 — Backend + DB | Registration and admin workflows |
| M5 — QA | Tested integrated application |
| M6 — Release | Deployed site, demo, and documentation |

## 8. Important security notes

- Use HTTPS in production.
- Hash passwords with a modern password-hashing algorithm such as Argon2id or bcrypt.
- Use prepared statements for every query containing user input.
- Validate input on both client and server.
- Enforce authorization on the server, not only by hiding admin buttons.
- Add CSRF protection for cookie-based sessions and escape output to reduce XSS risk.
- Do not commit `.env`, database passwords, API keys, or real participant data.
- Collect only the participant information that the fest genuinely needs.

## 9. Future enhancements

- Online payment integration through a trusted payment provider.
- QR-code check-in and attendance tracking.
- Email confirmations and reminder notifications.
- Certificate generation.
- Live event leaderboard/results.
- Analytics dashboard for registrations and event popularity.

## 10. Team contribution

Record each member's name, assigned module, GitHub issues, and pull requests in your project report. Every team member should work on a separate branch and submit changes through pull requests.
