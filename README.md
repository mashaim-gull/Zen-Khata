# Zen Khata — Operational Clarity

**Zen Khata** is a digital business ledger and accounting mobile app for small businesses. It is an internal internship project for **Zenvyro Labs**, with an original blue-theme interface designed .

> Powered by Zenvyro Labs

## Overview

Zen Khata helps small businesses manage customer and supplier ledgers, cash flow, inventory, bills, staff, and expenses from one mobile app. It also includes a dedicated admin panel for platform-level operations, including KYC review, user and business management, transaction oversight, announcements, and app settings.

## Features

### Authentication and onboarding

- Supabase email OTP login and verification
- Persistent authenticated sessions
- Independent 4-digit PIN app lock
- Biometric unlock for the app lock, separate from the Supabase authentication session
- KYC onboarding with front and back ID-card scans
- OCR-assisted CNIC and name extraction
- Selfie capture with liveness and face detection checks

### Admin KYC review

- Pending and processed KYC review queues
- Secure signed-URL viewing for submitted identity documents
- KYC approval and rejection workflows

### Party management

- Customer and supplier ledgers
- `You Gave` and `You Got` transaction entries
- Running party balances
- Soft deletion for ledger transactions

### Cash Book

- Cash inflow and outflow entries
- Receipt image uploads for cash records

### Stock Book

- Item registration and inventory tracking
- Low-stock alerts
- Stock movement ledger

### Bills and invoices

- Itemized bill and invoice line items
- Due-date tracking
- Paid, unpaid, and partial payment statuses
- Payment recording against bills and invoices

### Expense tracking

- Categorized expense records
- Category deletion guard that prevents deletion while a category is referenced by expenses

### Staff management

- Staff attendance tracking
- Salary advance recording
- Payroll and salary-run calculations

### Dashboard and reports

- Recent activity feed
- Seven-day cash-flow chart
- PDF and Excel exports

### Payments

- Bank ledger create, read, update, and delete operations
- Multi-rail QR-code generation for Raast, Easypaisa, JazzCash, and UPI

### Admin panel

- Platform dashboard
- User management
- Business management
- Transaction oversight
- Announcements
- App settings

### Branding

- Zenvyro Labs footer and logo throughout the application
- Zenvyro Labs branding in exported PDF reports

## Tech Stack

- **Flutter** — cross-platform mobile application framework
- **Supabase** — PostgreSQL database, Auth, Storage, and Row Level Security (RLS)
- **Riverpod** — state management
- **GoRouter** — declarative navigation and route guards
- **Google ML Kit** — text recognition (OCR) and face detection
- **Hive** — local caching and offline storage
- **fl_chart** — charts and data visualization
- **flutter_secure_storage** — secure PIN and biometric lock state storage

## Architecture

Zen Khata follows a clean, feature-first architecture. Each feature module separates its responsibilities into:

- **Presentation** — screens, widgets, and Riverpod providers
- **Domain** — entities, repository contracts, and business rules
- **Data** — Supabase data sources, models, and repository implementations

Data access is protected with owner-based Supabase Row Level Security using the `businesses.owner_id` ownership pattern, so business data remains scoped to its owner.

## Screenshots

Add product screenshots here as the UI is finalized. Suggested captures:

- Splash screen
- Business dashboard
- Party ledger
- Admin panel


```

## Getting Started

### Prerequisites

- Flutter SDK
- A Supabase project

### Setup

1. Clone the repository and enter the project directory.

   ```bash
   git clone <repository-url>
   cd zen_khata
   ```

2. Install dependencies.

   ```bash
   flutter pub get
   ```



3. Run the application.

   ```bash
   flutter run --dart-define-from-file=config/dart-defines.json
   ```

## Known Limitations

- **Payment reminders:** The UI and data model are present, but scheduled delivery is not fully wired. Reminders currently log only; zoned local-notification integration has not been completed.
- **Multi-business support:** Data is business-scoped, but there is not yet a user-facing interface for switching between multiple businesses under one profile.
- **Admin sub-screens:** Navigation for Announcements and App Settings is in place, but those screens were not deep-audited for complete CRUD coverage.

## License / Credits

Internal internship project for **Zenvyro Labs**.
