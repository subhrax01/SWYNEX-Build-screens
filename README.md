# SWYNEX — Field Service Booking Screens

A Flutter and Dart prototype for a field-service booking workflow, created for **SWYNEX Technologies App Development Internship — Task 02**.

The app demonstrates a simple booking lifecycle through a booking list, booking details, a new-booking form, and a confirmation screen. It uses Material 3 components and synthetic practice data.

## Overview

### Screens and features

| Screen | What it does |
| --- | --- |
| **Booking List** | Displays the 24 sample bookings, with search by booking ID, service, or technician. |
| **Status Filters** | Filters bookings by All, Pending, Open, Closed, or Cancelled. |
| **Booking Details** | Shows the selected booking's ID, service, slot, technician, and status. |
| **New Booking** | Creates a booking by selecting a service, time slot, and technician. |
| **Confirmation** | Displays the result after creating or cancelling a booking. |

### Booking rules

- New bookings are created with the `pending` status.
- A booking can be cancelled while its status is `pending` or `open`.
- A `closed` booking cannot be cancelled.
- The app validates that a service is selected before a new booking is created.
- Booking changes are stored in memory and reset when the app restarts.

## Tech stack

- **Language:** Dart
- **Framework:** Flutter
- **UI:** Material 3
- **External packages:** No third-party runtime package is required by the app.

## Project files

| File | Purpose |
| --- | --- |
| `main.dart` | Main Flutter application and all four screens |
| `practice-data (1).csv` | 24 synthetic booking records used by the prototype |
| `data-dictionary (1).csv` | Definitions and examples for the dataset fields |
| `validation-template (1).csv` | Blank template for recording validation test results |
| `pubspec.yaml` | Flutter project configuration and dependencies |
| `analysis_options.yaml` | Dart and Flutter lint configuration |

> **Note:** The Dart entry-point is currently at the repository root, not in `lib/`. Run the app with the explicit target shown below.

## Getting started

### Requirements

- Flutter SDK compatible with the Dart SDK constraint in `pubspec.yaml`
- Android Studio with an emulator, or a connected Android device

### Run locally

1. Clone this repository:
   ```bash
   git clone https://github.com/subhrax01/SWYNEX-Build-screens.git
   cd SWYNEX-Build-screens
   ```

2. Install the Flutter dependencies:
   ```bash
   flutter pub get
   ```

3. Check available devices:
   ```bash
   flutter devices
   ```

4. Run the application using the root-level Dart entry point:
   ```bash
   flutter run -t main.dart
   ```

## Sample dataset

The prototype starts with **24 synthetic booking records**.

| Field | Description |
| --- | --- |
| `booking_id` | Unique sample booking identifier |
| `service` | Installation, Repair, or Consultation |
| `slot` | 09:00, 10:30, or 14:00 |
| `status` | pending, open, or closed in the initial dataset |
| `technician` | Assigned sample technician |

The CSV files are included as reference data. The current app initializes its records directly in `main.dart`; it does not load the CSV at runtime.

## Scope and limitations

- This is a **UI and workflow prototype**, not a production booking platform.
- Booking records are held in application memory only.
- There is no backend, database, authentication, live technician availability, payment, or notification integration.
- The included validation CSV is a template; it does not contain completed test evidence.

## Author

**Subhranil Paul**  
B.Sc. Computer Science (Honours) Student  
SWYNEX Technologies — App Development Internship

---

*Built as a learning project to practise Flutter UI development, form validation, navigation, and basic state management.*
