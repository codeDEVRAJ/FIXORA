# Fixora

> A modern on-demand home service booking platform built using Flutter, GetX, and Supabase.

---

# 📌 Overview

Fixora is a full-stack service booking application where users can discover nearby professionals, book home services, schedule appointments, and manage payments (CoD) — while service providers can create services, manage requests, and accept customer bookings.

The project is being rebuilt from scratch with clean architecture, scalable structure, and production-style development practices.
this is my first production application so may be there are some faults or something wrong so sorry for that

This project is also being documented publicly on YouTube as a complete app development journey.

---

# 🚀 Core Features

## 👤 User Features

* User Authentication
* Browse Service Categories
* View Provider Profiles
* Search Services
* Book Services
* Date & Time Scheduling
* Payment Method Selection(mostly CoD we will )
* Booking Status Tracking 
* Reviews & Ratings
* Provider Notes
* Real-Time Booking Updates

---

## 🛠️ Provider Features

* Provider Authentication
* Create & Manage Services
* Add Service Pricing
* Select Operational Area
* Set Time Availability
* Receive Booking Requests
* Accept / Reject Bookings
* View Upcoming Jobs
* Provider Verification Badges
* Portfolio Uploads

---

# 🧱 Tech Stack

| Technology       | Usage                      |
| ---------------- | -------------------------- |
| Flutter          | Frontend Development       |
| Dart             | Programming Language       |
| GetX             | State Management & Routing |
| Supabase         | Backend & Database         |
| PostgreSQL       | Database                   |
| Supabase Auth    | Authentication             |
| Supabase Storage | Image Storage              |

---

# 📂 Project Structure

```bash
lib/
│
├── core/
│   ├── constants/
│   ├── utils/
│   ├── widgets/
│   └── helpers/
│
├── features/
│   │
│   ├── auth/
│   │   ├── api/
│   │   ├── controller/
│   │   ├── model/
│   │   ├── screen/
│   │   └── widget/
│   │
│   ├── user/
│   │   ├── api/
│   │   ├── controller/
│   │   ├── model/
│   │   ├── screen/
│   │   └── widget/
│   │
│   ├── provider/
│   │   ├── api/
│   │   ├── controller/
│   │   ├── model/
│   │   ├── screen/
│   │   └── widget/
│   │
│   ├── booking/
│   │   ├── api/
│   │   ├── controller/
│   │   ├── model/
│   │   ├── screen/
│   │   └── widget/
│   │
│   └── home/
│
├── routes/
│   ├── app_routes.dart
│   └── route_names.dart
│
├── service/
│   └── supabase_service.dart
│
├── theme/
│   ├── app_palette.dart
│   └── app_theme.dart
│
└── main.dart
```

---

# 🧠 Architecture Overview

Fixora follows a modular feature-based architecture.

Each feature contains:

```bash
api/
controller/
model/
screen/
widget/
```

---

## 📦 Models

Models are responsible for handling data structure.

Example:

* BookingModel
* AddServiceModel
* CustomerModel
* ProviderModel

Models convert JSON data from Supabase into Dart objects.

---

## 🌐 APIs

API layer handles communication with Supabase.

Example:

```dart
supabase.from('services').select();
```

Responsibilities:

* Fetch Data
* Insert Data
* Update Data
* Delete Data
* Handle Authentication

---

## 🧠 Controllers (GetX)

Controllers manage:

* App State
* API Calls
* Reactive Variables
* Business Logic

Example:

```dart
RxBool isLoading = false.obs;
```

---

## 🎨 UI Layer

Widgets and screens display data from controllers.

Responsibilities:

* UI Rendering
* User Interaction
* Navigation
* Forms

---

# 🗄️ Database Structure

## customers

| Column    | Type |
| --------- | ---- |
| id        | uuid |
| name      | text |
| email     | text |
| phone     | text |
| address   | text |
| city      | text |
| pincode   | text |
| photolink | text |

---

## providers

| Column       | Type    |
| ------------ | ------- |
| id           | uuid    |
| name         | text    |
| email        | text    |
| phone        | text    |
| address      | text    |
| city         | text    |
| verification | boolean |
| photolink    | text    |

---

## services

| Column      | Type    |
| ----------- | ------- |
| id          | uuid    |
| title       | text    |
| description | text    |
| price       | numeric |
| category    | text    |
| provider_id | uuid    |
| city        | text    |
| timeslot    | text    |
| full_day    | boolean |

---

## bookings

| Column            | Type    |
| ----------------- | ------- |
| id                | uuid    |
| customer_id       | uuid    |
| provider_id       | uuid    |
| service_id        | uuid    |
| customer_location | text    |
| provider_location | text    |
| selected_date     | date    |
| selected_time     | text    |
| payment_method    | text    |
| status            | text    |
| price             | numeric |

---

# 🔄 Booking Flow

```text
User Opens App
↓
Browse Services
↓
Open Provider Profile
↓
Select Date & Time
↓
Choose Payment Method
↓
Confirm Booking
↓
Booking Stored in Supabase
↓
Provider Receives Request
↓
Provider Accepts / Rejects
↓
Booking Status Updates
```

---

# 🎬 YouTube Development Series

## Planned Episodes

1. Project Introduction
2. Folder Structure Setup
3. Supabase Integration
4. Authentication System
5. User Profile Setup
6. Provider Profile Setup
7. Add Services Feature
8. Service Listing UI
9. Search & Categories
10. Booking Flow
11. Payment UI
12. Provider Requests System
13. Booking Acceptance Logic
14. Real-Time Updates
15. UI Polish & Animations
16. Deployment & Final Build

---

# 🎯 Development Goals

* Clean Architecture
* Scalable Structure
* Production-Level Flutter Practices
* Reusable Widgets
* Proper State Management
* Smooth UI/UX
* Real Backend Integration

---

# 📌 Future Improvements

* Push Notifications
* Google Maps Integration
* Live Location Tracking
* Online Payments
* Chat System
* AI Recommendations
* Multi-language Support
* Admin Dashboard

---

# ⚙️ Installation

## 1. Clone Repository

```bash
git clone https://github.com/yourusername/fixora.git
```

---

## 2. Install Packages

```bash
flutter pub get
```

---

## 3. Configure Supabase

Create a `.env` file:

```env
SUPABASE_URL=YOUR_SUPABASE_URL
SUPABASE_ANON_KEY=YOUR_SUPABASE_KEY
```

---

## 4. Run Application

```bash
flutter run
```

---

# 👨‍💻 Developer

Developed by Devraj Honmane.

This project is being built publicly as a learning journey and final-year application.

---

# ⭐ Final Vision

Fixora aims to become a modern and scalable service marketplace platform focused on simplicity, trust, and professional user experience.
