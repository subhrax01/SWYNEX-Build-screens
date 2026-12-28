# SWYNEX - Build Screens (Task 02)

Simulated **Field Service Booking** screen prototype built with **Flutter & Dart** (`Material 3`) as part of the SWYNEX Technologies App Development Internship (Curriculum V2 / Task 02).

## 1. Original-to-Output Workflow
1. **Baseline from Task 01:** Built upon the customer booking and cancellation state lifecycle mapped in Task 01 (`pending` → `open` → `closed` / `cancelled`).
2. **Dataset Alignment:** Integrated all 24 synthetic records directly from `practice-data.csv` (5 fields: `booking_id`, `service`, `slot`, `status`, `technician`) alongside `data-dictionary.csv`.
3. **Screen Prototype (`lib/main.dart`):**
   - **List Screen (`BookingListScreen`):** Displays all 24 booking records with real-time search (by ID, service, or technician) and status filter chips (`all`, `pending`, `open`, `closed`, `cancelled`).
   - **Detail Screen (`BookingDetailScreen`):** Shows all 5 fields for the selected booking with a terminal-state cancel guard (`closed` bookings cannot be cancelled).
   - **New Booking Form (`NewBookingScreen`):** Dropdown for service (`Installation`, `Repair`, `Consultation`), choice chips for slot and technician, and validation preventing submission without a selected service.
   - **Confirmation Screen (`ConfirmationScreen`):** Displays status confirmation after creating a new booking or cancelling an existing `pending`/`open` booking.
4. **Validation Testing:** Executed 3 test cases (Normal Input, Missing/Empty Input, Constraint Violation) and logged results in `validation-results.csv`.

## 2. Data Summary (`practice-data.csv`)
| Field | Values / Counts |
| :--- | :--- |
| `booking_id` | 24 synthetic IDs (`BOOKING-0001` to `BOOKING-0024`), preserved as text |
| `service` | Installation (10), Consultation (9), Repair (5) |
| `slot` | 09:00 (11), 10:30 (7), 14:00 (6) |
| `status` | closed (11), pending (10), open (3) |
| `technician` | Tech-B (10), Tech-A (7), Tech-C (7) |

## 3. Assumptions, Setup & Limitations
- **Setup:** Flutter & Dart, Android Studio, Material 3, tested on Android Emulator (`Pixel 10a`). No external third-party packages required.
- **Assumptions:** All records are synthetic practice data supplied for simulation. Booking IDs and state transitions follow the Task 01 workflow.
- **Limitations:** In-memory state only (changes reset when the app restarts); no backend database persistence or live payment/notification integration in Task 02.

## 4. Repository Contents
- `main.dart` — Complete Flutter screen prototype containing all 24 practice records
- `practice-data.csv` — Original supplied practice dataset (24 records)
- `data-dictionary.csv` — Field definitions
- `validation-results.csv` — Completed validation evidence (T01–T03)
- `README.md` — Documentation, workflow, setup, assumptions, and limitations
