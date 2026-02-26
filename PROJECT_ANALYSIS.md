# WattRoute - Project Analysis & Documentation

## 📱 Project Overview

**WattRoute** is a Flutter-based mobile application designed for **field service management and route navigation**. The app is specifically tailored for service technicians (particularly HVAC/maintenance workers) who need to manage their daily routes, visit multiple stops, complete tasks, and navigate efficiently between locations.

---

## 🎯 Core Purpose & Topic

**Primary Topic**: Field Service Route Management & Navigation System

**Main Functionality**: 
- Manage and navigate through multiple service stops/routes
- Track route progress and completion status
- Document work at each stop (notes, photos, task completion)
- Schedule and view upcoming appointments
- Real-time navigation with Google Maps integration
- Offline mode support for areas with poor connectivity

---

## 🏗️ Architecture & Technology Stack

### **Framework & State Management**
- **Flutter SDK**: ^3.10.7
- **GetX**: State management, routing, and dependency injection (v4.7.3)
- **Architecture Pattern**: MVC (Model-View-Controller) with GetX bindings

### **Key Dependencies**
- `flutter_screenutil`: Responsive UI design (v5.9.3)
- `google_maps_flutter`: Map integration and navigation (v2.14.0)
- `camera`: Photo/video capture for documentation (v0.11.3)
- `permission_handler`: Location, camera, notification permissions (v12.0.1)
- `table_calendar`: Schedule/calendar view (v3.2.0)
- `pinput`: OTP input for authentication (v6.0.1)
- `video_player`: Video playback support (v2.8.2)
- `google_fonts`: Typography (v8.0.0)
- `flutter_svg`: SVG image support (v2.2.3)

### **UI Theme**
- **Primary Color**: Teal (#00BFA5, #00D4B4)
- **Background**: Dark theme (#162628)
- **Fonts**: Raleway, Poppins, Inter, DrizyWiggy
- **Design**: Dark mode-focused with modern, professional aesthetic

---

## 📂 Project Structure

```
lib/
├── core/
│   ├── routes/          # Route definitions and navigation
│   └── theme/           # App-wide theme configuration
├── data/
│   └── models/          # Data models (StopModel, etc.)
├── modules/             # Feature modules (MVC structure)
│   ├── auth/           # Authentication (login, OTP, password reset)
│   ├── home/           # Home dashboard
│   ├── route/          # Route management
│   ├── navigation/     # Active navigation & route overview
│   ├── schedule/       # Calendar/schedule view
│   ├── stop_details/   # Individual stop task management
│   ├── stop_notes/     # Notes/documentation for stops
│   ├── confirm_completion/ # Stop completion confirmation
│   ├── route_dashboard/   # Route dashboard/overview
│   ├── map/            # Map views (arrival map)
│   ├── profile/        # User profile
│   ├── settings/       # App settings
│   ├── notifications/  # Notifications management
│   ├── permissions/    # Permission handling (location, camera)
│   ├── camera/         # Camera capture functionality
│   └── splash/         # Splash screen
└── widgets/            # Reusable UI components
    ├── botton_nav/     # Bottom navigation components
    ├── common/         # Common widgets
    └── controller/     # Widget controllers
```

---

## 🔑 Key Features & Functionality

### 1. **Authentication System**
- **Login**: Phone/email-based authentication
- **OTP Verification**: Two-factor authentication via OTP
- **Password Management**: Forgot password flow with OTP verification
- **Change Password**: Password update functionality

**Routes**: `/login`, `/loginOtp`, `/forgot-password`, `/forgotOtp`, `/chang-ePassword`

### 2. **Permission Management**
- **Location Permission**: Required for navigation and route tracking
- **Camera Permission**: Required for documenting work at stops
- **Notification Permission**: For route updates and reminders

**Routes**: `/enable-location`, `/enable-camera`, `/permissions/notification`

### 3. **Home Dashboard**
- **Route Progress**: Visual progress graph showing completed vs. total stops
- **Upcoming Stops**: List of scheduled stops with:
  - Stop title and address
  - Scheduled time
  - Status (Next Stop, Syncing, etc.)
  - Offline completion indicators
- **Offline Mode**: Banner notification when app is offline
- **Quick Actions**: Add new stops, view route details

**Key Data**:
- Tracks completed stops vs. total stops
- Shows next stop with highlighted status
- Displays sync status for offline-completed stops

### 4. **Route Management**
- **Route View**: Overview of today's/tomorrow's routes
- **Route Dashboard**: Detailed route information
- **Route Overview**: Complete route visualization
- **Route Statistics**:
  - Completed stops count
  - Total stops
  - Remaining stops
  - Estimated time
  - Total distance

**Routes**: `/route`, `/route_dashboard`, `/routeOverView`

### 5. **Active Navigation**
- **Real-time Navigation**: Google Maps integration with turn-by-turn directions
- **Navigation Data**:
  - Current speed and speed limit
  - Turn instructions (e.g., "Turn Right on to Market St")
  - Distance to next stop
  - Estimated arrival time
- **Next Stop Preview**: 
  - Stop title and address
  - VIP client indicators
  - Time remaining and distance
- **Map Features**:
  - Current location marker
  - Destination marker
  - Navigation route polyline
  - Camera controls (zoom, tilt, bearing)
- **Actions**: Skip stop, pause route, recenter map

**Routes**: `/routeActive`, `/arrival-map`

### 6. **Stop Management**
- **Stop Details**: 
  - Task checklist (e.g., "Inspect HVAC Unit", "Replace Filters", "Clean Area & Sign Off")
  - Task completion tracking
  - Stop information
- **Stop Notes**:
  - Text notes (max 500 characters)
  - Status selection
  - Notes history
  - Save/cancel functionality
- **Confirm Completion**:
  - Mark stop as completed
  - Edit completion summary
  - Completion confirmation

**Routes**: `/stop-details`, `/stop-notes`, `/confirm-completion`

### 7. **Schedule/Calendar**
- **Calendar View**: 
  - Week/Month view toggle
  - Date selection
  - Focused day display
- **Scheduled Stops**:
  - Time-based list
  - Stop title and location
  - Status indicators (Completed, In Progress, Scheduled)
  - Color-coded status (Green: Completed, Orange: In Progress, Teal: Scheduled)

**Route**: `/schedule`

### 8. **Additional Features**
- **Notifications**: Notification management and history
- **Profile**: User profile information
- **Settings**: App configuration and preferences
- **Camera**: Photo/video capture for work documentation

**Routes**: `/notifications`, `/profile`, `/settings`

---

## 🔄 User Workflow

### **Typical User Journey**:

1. **App Launch** → Splash Screen
2. **Authentication** → Login → OTP Verification
3. **Permissions** → Grant Location & Camera permissions
4. **Home Dashboard** → View route progress and upcoming stops
5. **Start Route** → Navigate to first stop
6. **Active Navigation** → Follow turn-by-turn directions
7. **Arrive at Stop** → View stop details and tasks
8. **Complete Tasks** → Check off task items
9. **Add Notes** → Document work performed
10. **Confirm Completion** → Mark stop as completed
11. **Navigate to Next Stop** → Repeat process
12. **View Schedule** → Check upcoming appointments
13. **Profile/Settings** → Manage account and preferences

---

## 📊 Data Models

### **StopModel**
```dart
- title: String
- address: String
- time: String
- status: StopStatus (done, pending, skipped)
- infoText: String? (optional)
```

### **Stop Status Types**
- `done`: Completed stops
- `pending`: Upcoming/scheduled stops
- `skipped`: Skipped stops

---

## 🎨 UI/UX Design Philosophy

- **Dark Theme**: Primary design with dark background (#162628)
- **Teal Accent**: Primary accent color (#00BFA5, #00D4B4) for highlights and CTAs
- **Responsive**: Uses ScreenUtil for multi-device support
- **Professional**: Clean, modern interface suitable for field workers
- **Accessibility**: Fixed text scale factor to prevent UI breaking

---

## 🔌 Integration Points

1. **Google Maps API**: Navigation, route visualization, location services
2. **Camera API**: Photo/video capture for documentation
3. **Location Services**: GPS tracking, geofencing
4. **Backend API**: (Implied but not visible in codebase)
   - Authentication endpoints
   - Route data synchronization
   - Stop status updates
   - Notes and documentation upload

---

## 🚀 Key Technical Highlights

1. **Offline Support**: App tracks offline-completed stops and syncs when online
2. **Real-time Navigation**: Live navigation with speed tracking and turn-by-turn directions
3. **Task Management**: Checklist-based task completion at each stop
4. **Documentation**: Notes and camera integration for work documentation
5. **Calendar Integration**: Schedule management with calendar view
6. **Permission Handling**: Comprehensive permission management for location, camera, notifications

---

## 📝 Notes & Observations

- The app appears to be designed for **HVAC/maintenance service technicians** based on sample data (e.g., "HVAC Maintenance", "Filter Replacement")
- **Offline-first approach**: Supports offline completion and sync
- **VIP Client Support**: Special indicators for VIP clients
- **Status Tracking**: Multiple status types (Syncing, Next Stop, Completed, In Progress, Scheduled)
- **Route Optimization**: Tracks distance and estimated time for route planning

---

## 🎯 Target Users

**Primary Users**: Field service technicians, maintenance workers, delivery drivers, or any professionals who need to:
- Visit multiple locations in a day
- Complete tasks at each location
- Navigate efficiently between stops
- Document work performed
- Track route progress and completion

---

## 📌 Summary

**WattRoute** is a comprehensive **field service management and navigation application** that helps service technicians efficiently manage their daily routes, navigate between stops, complete tasks, and document their work. The app combines route planning, real-time navigation, task management, and documentation features into a single, user-friendly mobile platform.

**Core Value Proposition**: Streamline field service operations by providing an all-in-one solution for route management, navigation, task completion, and work documentation.

