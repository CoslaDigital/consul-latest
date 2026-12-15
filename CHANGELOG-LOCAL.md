# Changelog

The format is based on [Keep a Changelog](http://keepachangelog.com/en/1.0.0/).

## [v2.6.1-local.1](https://github.com/cosladigital/consul-latest/tree/2.6.1-local.1) (2026-12-15)

## What's Changed

### Added

* Feature: Add results view to Legislation Questions
* Feature: Add view icon to Legislation Processes index
* Feature: Legislation Questions - add csv download

### Changed

* Polls: don't display comments on Polls
* Merge release 2.6.1 into Cosla Latest
* Offers: enhance admin collaborations view with status and date columns

### Fixed

* reinstate feature switch for Offers
* Remove requirement to validate the document number of a user when casting a vote in a poll if skip_verification is of

## [2.6.0-local.1](https://github.com/cosladigital/consul-latest/tree/2.6.0-local.1) (2026-11-25)

## What's Changed

### Added

* Feature: Add My Offers to the My Content page
* Offers: Add audit logging to Offers and Proposal Matches
* Offers: enhance admin collaborations view with status and date columns
* User Verification: Add ability to customise verification pipeline using Email, Residence, SMS
* Geozones:  Add parent and child to Geozones to enable nesting of geozones in future
* Security: Add rackattack geofencing and login rate limiting
* Add feature switch for NEC card login

### Changed

* Polling Booths: allow booths to be created at any time
* Polling Booths: extend recount window to 3 weeks to give more flexibility in assigning shifts for ballot uploads
* Proposal Kinds: create a proposal kinds component for sidebar
* Refactor: extract and improve global postal code validation
* Ai Moderation: enhancements to UX to let user know comment has been moderated and add notification to Admin
* My Area: Make My Area Landing Page optional controlled by feature switch
* Budgets: refine budget selection to only display unfished budgets on the budgets list

### Fixed

* mask usernames for NEC card users in budgets, proposals and comments
* mask usernames in comments
* Fix videourl parser to accept youtube shorts

**Full Changelog**:

## [2.6.0-syp.1](https://github.com/cosladigital/consul-latest/tree/2.6.0-syp.1) (2026-10-23)

## What's Changed

### Added

* Feature: Add customisable language set for Elections
* Feature: NEC Card- added strategy for custom numbers
* Feature: My Area- added a landing page which displays processes for my geozone
* NEC Card: added a dedicated login page for NEC cards
* Feature: Budget owner- added budget owner role
* Security: add rack attack geofencing and rate limiting
* Feature: Geozones: hierarchical geozone routing and add ancestor traversal methods to the Geozone model
* Feature: Add feature setting to restrict debate creation to Admin only
* Feature: Give users ability to make documents private
* Feature: Add user lock/unlock functionality to admin users index
* Feature: add voter density auditing and spatial analysis for budget balloting
* Feature: add election type to budgets
* Feature: Settings - restrict login to the domain listed in the official email setting
* Feature: Settings - create feature switch to control whether processes are displayed to guest users

### Changed

* Maps: added geozone and points as layers
* Maps: added new background layers
* Maps: snap dynamically to bounds
* Budgets: amend index page to display all open budgets instead of most recent budget
* Budgets: sort admin view alphabetically and add search to admin view
* Budgets: clean style of budget phases view
* Budgets: Update STV voting to deal with edge cases
* Budgets: Improve STV reports

### Fixed

* cleaned up behaviour of obfuscation of local login
* make invalid geozone error user friendly
* Fix videourl parser to accept youtube shorts

**Full Changelog**:

## [2.5.1-local.1](https://github.com/cosladigital/consul-latest/tree/2.5.1-local.1) (2026-7-15)

### Added

* Add kind to Proposals to allow filtering of proposals by type
* Add filter to Proposals Admin to show proposals by kind
* Ai moderation
* Link to custom documentation added to Admin dash
* Auto create milestones when mutual aid phase changes
* Add milestone status link to admin menu

### Changed

* change behaviour of mapping add accessibilty and auto bounds to map
* add terrain and satellite base layers to map
* improved behaviour of import users rake script
* add updated_at to proposals admin table view
* improvements to Mutual Aid dashboard and emails

### Fixed

* Enforce Ownership Isolation for Process Managers (Budgets & Legislation) - process managers can only manage their own
  processes
* Update custom branding for efficiency

* [Full Changelog:](https://github.com/CoslaDigital/consul-latest/compare/v2.4.1-local-4...2.5.1-local.1)

## [2.4.1-local.4](https://github.com/cosladigital/consul-latest/tree/2.4.1-local.4) (2026-5-5)

### Added
* Add pexel image suggestions
* Milestones: Allow proposal owners to manage Milestones
* Mutual Aid: Mutual Aid module in https://github.com/CoslaDigital/consul-latest/pull/150
* Sentiment Analysis: Added Sentiment analysis to comments in Machine Learning code
* Sensemaking: added experimental sensemaking code to analyse processes using AI
* Security:  obfuscate usernames in comments 
* Security: allow use of 2 Factor Authentication and add feature switch to force for admins
* Feature: Add feature setting to restrict debate creation to Admin only
* Feature: Give users ability to make documents private
* Add user lock/unlock functionality to admin users index
* Feature: add voter density auditing and spatial analysis for budget balloting
### Changed
* Display results on Admin poll results page
* Replace python Machine Learning scripts with integrated ruby code using RubyLLM
* Proposals: add published/draft to Admin view 
### Fixed
* restore custom proposals download
*  make invalid geozone error user friendly

**Full Changelog**: https://github.com/CoslaDigital/consul-latest/commits/v2.4.1-local.2

## [2.4.1-local.1](https://github.com/cosladigital/consul-latest/tree/2.4.1-local.1) (2025-12-23)

### Added

* Feature: make it possible to move cards between pages
* Feature: add events calendar
* Feature: add homepage upcoming events widget
* Feature: add ability to login using an ID card number
* Feature:add csv download to proposals

### Changed

* Refactor: Update layout of Sign in and Registration pages to improve messaging for myaccount and young scot
* Feature: Send notification to admin address when proposal published
* Refactor: proposals form
* update registration page to break organisation out from individual sign up
* Refactor: changed to size and rendering of the homepage header image

### Fixed

* Add correct currency to proposals
* Display correct currency symbol for budget in dossier
* Improve image rendering on proposals and investments
* Improved mobile layout for proposals

### Full Changelog: https://github.com/CoslaDigital/consul-latest/compare/v2.3.1-local.4...v2.4.1-local.1

## [2.3.1-local.4](https://github.com/cosladigital/consul-latest/tree/2.3.1-local.4) (2025-08-01)

### Added
- add ability to create and manage optional custom questions in budgets

### Changed
- add summary and description fields to budget investments exporter

### Fixed


## [2.3.1-local.3](https://github.com/cosladigital/consul-latest/tree/2.3.1-local.3) (2025-07-03)

### Added
- add feature switch to hide dashboard progress graph 
- display version information from CHANGELOG-LOCAL.md

### Changed
- Refactor to add url to release in Admin dashboard

### Fixed
- Display correct currency symbol for budget in dossier 
- display formatted price for proposals 
- **fix:** typo in edit dossier form causing 500 error 
- **Fix:** fixed bug in registration form for organizations


## [2.3.1-local.2](https://github.com/cosladigital/consul-latest/tree/2.3.1-local.2) (2025-06-13)

### Added

### Changed

### Fixed
- **Fix:** fixed bug in registration form for organizations

## [2.3.1-local.1](https://github.com/cosladigital/consul-latest/tree/2.3.1-local.1) (2025-06-03)

[Base Changelog](https://github.com/consuldemocracy/consuldemocracy/compare/2.3.0...2.3.1)

### Added

- **Feature:** Admins can manually set a Budget Investment Proposal as a winner
- **Feature:** Version information now displayed on Admin dashboard
- **Feature:** Send notification to Admin when an organisation registers
- **Feature:** Added Process manager role which cn create/manage processes
- **Feature** Added local change log

### Changed

### Fixed
