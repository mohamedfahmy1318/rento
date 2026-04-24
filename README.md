# Rento Go - منصة إيجار العقارات والسيارات

A comprehensive property and car rental platform built with Flutter (Mobile App), PHP (Backend API), and PHP (Admin Dashboard).

## 🏗️ Project Structure

```
rento_go/
├── lib/                      # Flutter App Source
│   ├── core/                 # Theme, Constants, Localization
│   ├── models/               # Data Models
│   ├── providers/            # State Management (Provider)
│   ├── screens/              # UI Screens
│   ├── services/             # API Services
│   └── main.dart             # App Entry Point
├── backend/                  # PHP Backend API
│   ├── api/                  # API Endpoints & Controllers
│   ├── config/               # Database & Constants
│   ├── database/             # SQL Schema
│   └── helpers/              # Utility Classes
├── admin/                    # PHP Admin Dashboard
│   ├── includes/             # Header, Footer
│   └── *.php                 # Admin Pages
├── uploads/                  # Media Upload Directory
└── assets/                   # Flutter Assets
```

## 🚀 Quick Start

### Prerequisites

- **XAMPP** (Apache + MySQL + PHP 7.4+)
- **Flutter SDK** 3.0+
- **Android Studio** / **VS Code**

### 1. Database Setup

1. Start XAMPP (Apache & MySQL)
2. Open phpMyAdmin: http://localhost/phpmyadmin
3. Create database named `rento_go`
4. Import the schema:
   ```
   backend/database/schema.sql
   ```

### 2. Backend API Setup

1. Ensure the project is in `C:\xampp\htdocs\rento_go`
2. Configure database in `backend/config/database.php`:
   ```php
   private $host = 'localhost';
   private $dbname = 'rento_go';
   private $username = 'root';
   private $password = '';
   ```
3. API will be available at: `http://localhost/rento_go/backend/api`

### 3. Admin Dashboard

1. Access: `http://localhost/rento_go/admin`
2. Default credentials:
   - Email: `admin@rentogo.com`
   - Password: `password`

### 4. Flutter App Setup

```bash
cd c:\xampp\htdocs\rento_go
flutter pub get
flutter run
```

## 📱 Features

### Mobile App (Flutter)
- ✅ Light/Dark theme with RTL support (Arabic, English, Hebrew)
- ✅ Property listings (Apartments, Villas, Shops, Student Housing, Lands)
- ✅ Car rentals (Daily use, Wedding, Tourism)
- ✅ Search & filtering by region, city, type
- ✅ Favorites management
- ✅ User authentication (Phone/Email)
- ✅ My listings management
- ✅ In-app purchases (iOS/Android)

### Backend API (PHP)
- ✅ JWT Authentication
- ✅ RESTful API endpoints
- ✅ Image/Video upload handling
- ✅ Pagination support
- ✅ Input validation

### Admin Dashboard (PHP)
- ✅ Dashboard with statistics
- ✅ Listing management & approval workflow
- ✅ User management (block/trust)
- ✅ Plans & pricing management
- ✅ Regions & cities management
- ✅ CMS pages (Privacy, Terms, Disclaimer)
- ✅ Payments & reports
- ✅ Audit logs

## 🔌 API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/auth/register` | POST | User registration |
| `/auth/login` | POST | User login |
| `/listings` | GET | Get all listings |
| `/properties` | GET/POST | Properties CRUD |
| `/cars` | GET/POST | Cars CRUD |
| `/favorites` | GET/POST/DELETE | Manage favorites |
| `/plans` | GET | Get available plans |
| `/regions` | GET | Get regions & cities |
| `/pages/{slug}` | GET | Get CMS page content |

## 🌐 Supported Languages

- العربية (Arabic) - RTL
- English (English) - LTR  
- עברית (Hebrew) - RTL

## 📋 User Types

| Type | Arabic | Can List Properties | Can List Cars |
|------|--------|---------------------|---------------|
| `renter` | مستأجر | ✅* | ✅* |
| `owner` | مالك عقار | ✅* | ✅* |
| `car_lessor` | مؤجر سيارات | ✅* | ✅* |
| `office` | مكتب عقارات | ✅* | ✅* |

> **Note:** All registered users can create listings. A subscription package is required to publish/activate the listing. Users without an active subscription will be prompted to purchase one when saving.

## 🔐 Security Notes

- Change `JWT_SECRET` in production (`backend/config/constants.php`)
- Update admin password after first login
- Configure CORS for production domains
- Use HTTPS in production

## 📄 License

This project is proprietary software for Rento Go platform.
