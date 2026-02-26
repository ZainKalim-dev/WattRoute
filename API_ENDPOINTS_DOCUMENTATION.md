# WattRoute - API Endpoints Documentation

This document lists all the API endpoints necessary to make the WattRoute application fully dynamic and functional.

---

## 🔐 Authentication Endpoints

### 1. **POST** `/api/auth/login`
**Purpose**: Authenticate user with email/phone and password to initiate login process.

**Request Fields:**
- `email` (string, required): User email or phone number
- `password` (string, required): User password

**Response Fields:**
- `success` (boolean): Request status
- `message` (string): Response message
- `data`: 
  - `userId` (string): User identifier
  - `requiresOtp` (boolean): Whether OTP verification is needed
  - `otpSentTo` (string): Email/phone where OTP was sent

---

### 2. **POST** `/api/auth/verify-otp`
**Purpose**: Verify OTP code sent during login process and complete authentication.

**Request Fields:**
- `userId` (string, required): User identifier from login
- `otp` (string, required): 6-digit OTP code
- `type` (string, required): "login" | "forgot-password"

**Response Fields:**
- `success` (boolean): Verification status
- `message` (string): Response message
- `data`:
  - `token` (string): JWT authentication token
  - `refreshToken` (string): Refresh token for token renewal
  - `user` (object): User profile data
  - `expiresIn` (number): Token expiration time in seconds

---

### 3. **POST** `/api/auth/forgot-password`
**Purpose**: Request password reset OTP to be sent to user's email/phone.

**Request Fields:**
- `email` (string, required): User email or phone number

**Response Fields:**
- `success` (boolean): Request status
- `message` (string): Response message
- `data`:
  - `otpSentTo` (string): Masked email/phone where OTP was sent
  - `expiresIn` (number): OTP expiration time in seconds

---

### 4. **POST** `/api/auth/verify-forgot-password-otp`
**Purpose**: Verify OTP for password reset and get token to change password.

**Request Fields:**
- `email` (string, required): User email or phone
- `otp` (string, required): 6-digit OTP code

**Response Fields:**
- `success` (boolean): Verification status
- `message` (string): Response message
- `data`:
  - `resetToken` (string): Token for password change
  - `expiresIn` (number): Reset token expiration time

---

### 5. **POST** `/api/auth/change-password`
**Purpose**: Change user password using reset token from forgot password flow.

**Request Fields:**
- `resetToken` (string, required): Token from OTP verification
- `newPassword` (string, required): New password
- `confirmPassword` (string, required): Password confirmation

**Response Fields:**
- `success` (boolean): Password change status
- `message` (string): Response message

---

### 6. **POST** `/api/auth/refresh-token`
**Purpose**: Refresh expired authentication token using refresh token.

**Request Fields:**
- `refreshToken` (string, required): Refresh token from login

**Response Fields:**
- `success` (boolean): Refresh status
- `data`:
  - `token` (string): New JWT token
  - `refreshToken` (string): New refresh token
  - `expiresIn` (number): Token expiration time

---

### 7. **POST** `/api/auth/logout`
**Purpose**: Logout user and invalidate current session tokens.

**Request Fields:**
- `token` (string, required): Current authentication token (in header)

**Response Fields:**
- `success` (boolean): Logout status
- `message` (string): Response message

---

## 👤 User Profile Endpoints

### 8. **GET** `/api/user/profile`
**Purpose**: Get current authenticated user's profile information.

**Request Fields:**
- None (uses authentication token from header)

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `id` (string): User ID
  - `name` (string): Full name
  - `email` (string): Email address
  - `phone` (string): Phone number
  - `employeeId` (string): Employee ID
  - `team` (string): Team/Department name
  - `location` (string): Assigned territory/location
  - `profileImage` (string, nullable): Profile image URL
  - `stats`:
    - `totalStops` (number): Total stops assigned
    - `completedStops` (number): Completed stops count
    - `onTimePercentage` (number): On-time completion percentage
  - `appVersion` (string): Current app version

---

### 9. **PUT** `/api/user/profile`
**Purpose**: Update user profile information.

**Request Fields:**
- `name` (string, optional): Full name
- `phone` (string, optional): Phone number
- `profileImage` (file, optional): Profile image file

**Response Fields:**
- `success` (boolean): Update status
- `message` (string): Response message
- `data`: Updated user profile object

---

## 🗺️ Route Management Endpoints

### 10. **GET** `/api/routes`
**Purpose**: Get list of routes assigned to the authenticated user, filtered by date.

**Request Fields (Query Parameters):**
- `date` (string, optional): Date in YYYY-MM-DD format (default: today)
- `status` (string, optional): Filter by status ("active", "completed", "scheduled")
- `page` (number, optional): Page number for pagination
- `limit` (number, optional): Items per page

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `routes` (array): List of route objects
    - `routeId` (string): Unique route identifier
    - `routeNumber` (string): Route number/name
    - `date` (string): Route date
    - `status` (string): Route status
    - `totalStops` (number): Total stops in route
    - `completedStops` (number): Completed stops count
    - `estimatedTime` (string): Estimated completion time
    - `totalDistance` (string): Total route distance
    - `optimizationStatus` (string): Route optimization status
  - `pagination`:
    - `currentPage` (number)
    - `totalPages` (number)
    - `totalItems` (number)

---

### 11. **GET** `/api/routes/{routeId}`
**Purpose**: Get detailed information about a specific route including all stops and statistics.

**Request Fields:**
- `routeId` (string, required): Route identifier (path parameter)

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `routeId` (string): Route identifier
  - `routeNumber` (string): Route number
  - `date` (string): Route date
  - `status` (string): Route status
  - `statusBadge` (string): Status badge text
  - `statistics`:
    - `totalStops` (number): Total stops
    - `completedStops` (number): Completed stops
    - `remainingStops` (number): Remaining stops
    - `estimatedTime` (string): Estimated completion time
    - `totalDistance` (string): Total distance in miles
    - `totalMiles` (string): Total miles
  - `stops` (array): List of stops in route
  - `routePolyline` (string, nullable): Encoded polyline for map visualization
  - `startLocation` (object): Starting location coordinates
  - `endLocation` (object): Ending location coordinates

---

### 12. **GET** `/api/routes/{routeId}/overview`
**Purpose**: Get route overview with map markers and polyline for visualization.

**Request Fields:**
- `routeId` (string, required): Route identifier (path parameter)

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `routeId` (string): Route identifier
  - `markers` (array): Array of map markers
    - `markerId` (string): Marker identifier
    - `type` (string): Marker type ("start", "stop", "current")
    - `latitude` (number): Latitude coordinate
    - `longitude` (number): Longitude coordinate
    - `title` (string): Marker title
  - `polyline` (object):
    - `encodedPolyline` (string): Encoded polyline string
    - `points` (array): Array of coordinate points
  - `bounds` (object): Map bounds for camera positioning

---

### 13. **POST** `/api/routes/{routeId}/start`
**Purpose**: Start a route and begin navigation to first stop.

**Request Fields:**
- `routeId` (string, required): Route identifier (path parameter)
- `currentLocation` (object, optional): Current GPS location
  - `latitude` (number)
  - `longitude` (number)

**Response Fields:**
- `success` (boolean): Start status
- `message` (string): Response message
- `data`:
  - `routeId` (string): Route identifier
  - `status` (string): Updated route status ("active")
  - `startedAt` (string): Timestamp when route started
  - `firstStop` (object): First stop details

---

### 14. **POST** `/api/routes/{routeId}/pause`
**Purpose**: Pause an active route temporarily.

**Request Fields:**
- `routeId` (string, required): Route identifier (path parameter)
- `reason` (string, optional): Reason for pausing

**Response Fields:**
- `success` (boolean): Pause status
- `message` (string): Response message
- `data`:
  - `routeId` (string): Route identifier
  - `status` (string): Updated route status ("paused")

---

### 15. **POST** `/api/routes/{routeId}/resume`
**Purpose**: Resume a paused route.

**Request Fields:**
- `routeId` (string, required): Route identifier (path parameter)

**Response Fields:**
- `success` (boolean): Resume status
- `message` (string): Response message
- `data`:
  - `routeId` (string): Route identifier
  - `status` (string): Updated route status ("active")

---

## 🏢 Stop Management Endpoints

### 16. **GET** `/api/routes/{routeId}/stops`
**Purpose**: Get all stops for a specific route with their details and status.

**Request Fields:**
- `routeId` (string, required): Route identifier (path parameter)
- `status` (string, optional): Filter by status ("pending", "done", "skipped")
- `sortBy` (string, optional): Sort order ("time", "distance", "priority")

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `stops` (array): List of stop objects
    - `stopId` (string): Unique stop identifier
    - `title` (string): Stop title/name
    - `address` (string): Full address
    - `latitude` (number): Latitude coordinate
    - `longitude` (number): Longitude coordinate
    - `scheduledTime` (string): Scheduled time (ISO format)
    - `timeWindow` (string): Time window (e.g., "1:00 PM - 2:00 PM")
    - `status` (string): Stop status ("pending", "done", "skipped", "in-progress")
    - `priority` (string, optional): Priority level ("high", "medium", "low")
    - `isVipClient` (boolean): VIP client indicator
    - `infoText` (string, nullable): Additional stop information
    - `estimatedArrival` (string, nullable): Estimated arrival time
    - `distanceFromCurrent` (string, nullable): Distance from current location

---

### 17. **GET** `/api/stops/{stopId}`
**Purpose**: Get detailed information about a specific stop including tasks and requirements.

**Request Fields:**
- `stopId` (string, required): Stop identifier (path parameter)

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `stopId` (string): Stop identifier
  - `title` (string): Stop title
  - `address` (string): Full address
  - `latitude` (number): Latitude coordinate
  - `longitude` (number): Longitude coordinate
  - `scheduledTime` (string): Scheduled time
  - `status` (string): Current status
  - `customer` (object):
    - `name` (string): Customer name
    - `phone` (string): Contact phone
    - `email` (string, nullable): Contact email
    - `isVip` (boolean): VIP status
  - `tasks` (array): List of tasks
    - `taskId` (string): Task identifier
    - `title` (string): Task title
    - `description` (string, nullable): Task description
    - `completed` (boolean): Completion status
    - `required` (boolean): Whether task is required
  - `notes` (array, nullable): Previous notes for this stop
  - `attachments` (array, nullable): Photos/documents attached
  - `specialInstructions` (string, nullable): Special instructions

---

### 18. **PUT** `/api/stops/{stopId}/status`
**Purpose**: Update stop status (mark as in-progress, completed, or skipped).

**Request Fields:**
- `stopId` (string, required): Stop identifier (path parameter)
- `status` (string, required): New status ("in-progress", "done", "skipped")
- `currentLocation` (object, optional): GPS location when status changed
  - `latitude` (number)
  - `longitude` (number)
  - `timestamp` (string): ISO timestamp

**Response Fields:**
- `success` (boolean): Update status
- `message` (string): Response message
- `data`:
  - `stopId` (string): Stop identifier
  - `status` (string): Updated status
  - `updatedAt` (string): Update timestamp

---

### 19. **PUT** `/api/stops/{stopId}/tasks/{taskId}`
**Purpose**: Update task completion status within a stop.

**Request Fields:**
- `stopId` (string, required): Stop identifier (path parameter)
- `taskId` (string, required): Task identifier (path parameter)
- `completed` (boolean, required): Task completion status

**Response Fields:**
- `success` (boolean): Update status
- `message` (string): Response message
- `data`:
  - `taskId` (string): Task identifier
  - `completed` (boolean): Updated completion status
  - `completedAt` (string, nullable): Completion timestamp

---

### 20. **POST** `/api/stops/{stopId}/skip`
**Purpose**: Skip a stop with optional reason.

**Request Fields:**
- `stopId` (string, required): Stop identifier (path parameter)
- `reason` (string, optional): Reason for skipping
- `currentLocation` (object, optional): GPS location

**Response Fields:**
- `success` (boolean): Skip status
- `message` (string): Response message
- `data`:
  - `stopId` (string): Stop identifier
  - `status` (string): Updated status ("skipped")
  - `skippedAt` (string): Skip timestamp

---

## 📝 Stop Notes & Documentation Endpoints

### 21. **POST** `/api/stops/{stopId}/notes`
**Purpose**: Save notes and documentation for a specific stop.

**Request Fields:**
- `stopId` (string, required): Stop identifier (path parameter)
- `notes` (string, required): Notes text (max 500 characters)
- `status` (string, optional): Status associated with notes
- `attachments` (array, optional): Array of file attachments
  - `type` (string): "photo" | "video" | "document"
  - `file` (file): File data
  - `caption` (string, optional): File caption

**Response Fields:**
- `success` (boolean): Save status
- `message` (string): Response message
- `data`:
  - `noteId` (string): Note identifier
  - `stopId` (string): Stop identifier
  - `notes` (string): Saved notes
  - `createdAt` (string): Creation timestamp
  - `attachments` (array): Uploaded attachment URLs

---

### 22. **GET** `/api/stops/{stopId}/notes`
**Purpose**: Get all notes and documentation history for a specific stop.

**Request Fields:**
- `stopId` (string, required): Stop identifier (path parameter)
- `page` (number, optional): Page number
- `limit` (number, optional): Items per page

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `notes` (array): List of note objects
    - `noteId` (string): Note identifier
    - `notes` (string): Note text
    - `status` (string, nullable): Associated status
    - `createdAt` (string): Creation timestamp
    - `createdBy` (object): Creator information
    - `attachments` (array): Attachment URLs
  - `pagination`: Pagination metadata

---

### 23. **POST** `/api/stops/{stopId}/attachments`
**Purpose**: Upload photos, videos, or documents for a stop.

**Request Fields:**
- `stopId` (string, required): Stop identifier (path parameter)
- `file` (file, required): File to upload
- `type` (string, required): File type ("photo", "video", "document")
- `caption` (string, optional): File caption/description

**Response Fields:**
- `success` (boolean): Upload status
- `message` (string): Response message
- `data`:
  - `attachmentId` (string): Attachment identifier
  - `url` (string): File URL
  - `thumbnailUrl` (string, nullable): Thumbnail URL for images/videos
  - `type` (string): File type
  - `size` (number): File size in bytes
  - `uploadedAt` (string): Upload timestamp

---

## ✅ Stop Completion Endpoints

### 24. **POST** `/api/stops/{stopId}/complete`
**Purpose**: Mark a stop as completed with completion summary and confirmation.

**Request Fields:**
- `stopId` (string, required): Stop identifier (path parameter)
- `completionSummary` (string, optional): Completion summary text
- `allTasksCompleted` (boolean, required): Whether all tasks are completed
- `completionTime` (string, required): Completion timestamp (ISO format)
- `location` (object, required): GPS location at completion
  - `latitude` (number)
  - `longitude` (number)
- `signature` (file, optional): Customer signature image
- `customerFeedback` (object, optional): Customer feedback
  - `rating` (number): Rating (1-5)
  - `comments` (string): Feedback comments

**Response Fields:**
- `success` (boolean): Completion status
- `message` (string): Response message
- `data`:
  - `stopId` (string): Stop identifier
  - `status` (string): Updated status ("done")
  - `completedAt` (string): Completion timestamp
  - `nextStop` (object, nullable): Next stop information if available

---

### 25. **PUT** `/api/stops/{stopId}/completion-summary`
**Purpose**: Update or edit completion summary for a completed stop.

**Request Fields:**
- `stopId` (string, required): Stop identifier (path parameter)
- `completionSummary` (string, required): Updated summary text

**Response Fields:**
- `success` (boolean): Update status
- `message` (string): Response message
- `data`:
  - `stopId` (string): Stop identifier
  - `completionSummary` (string): Updated summary
  - `updatedAt` (string): Update timestamp

---

## 📅 Schedule & Calendar Endpoints

### 26. **GET** `/api/schedule`
**Purpose**: Get scheduled stops for a date range with calendar view support.

**Request Fields (Query Parameters):**
- `startDate` (string, required): Start date in YYYY-MM-DD format
- `endDate` (string, required): End date in YYYY-MM-DD format
- `status` (string, optional): Filter by status
- `format` (string, optional): Response format ("calendar" | "list")

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `scheduledStops` (array): List of scheduled stops
    - `stopId` (string): Stop identifier
    - `title` (string): Stop title
    - `subtitle` (string): Stop subtitle/description
    - `location` (string): Location address
    - `scheduledTime` (string): Scheduled time
    - `timeWindow` (string): Time window
    - `status` (string): Current status
    - `statusColor` (string): Status color code
    - `inProgress` (boolean): Whether stop is in progress
    - `routeId` (string): Associated route ID
  - `calendarData` (object, if format="calendar"):
    - `datesWithStops` (array): Array of dates that have stops
    - `stopCountsByDate` (object): Stop counts grouped by date

---

### 27. **GET** `/api/schedule/{date}`
**Purpose**: Get all scheduled stops for a specific date.

**Request Fields:**
- `date` (string, required): Date in YYYY-MM-DD format (path parameter)

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `date` (string): Requested date
  - `stops` (array): List of stops for that date
  - `statistics`:
    - `totalStops` (number): Total stops
    - `completedStops` (number): Completed stops
    - `inProgressStops` (number): In-progress stops
    - `scheduledStops` (number): Scheduled stops

---

## 🧭 Navigation & Location Endpoints

### 28. **GET** `/api/navigation/route/{routeId}/directions`
**Purpose**: Get turn-by-turn navigation directions for active route navigation.

**Request Fields:**
- `routeId` (string, required): Route identifier (path parameter)
- `currentLocation` (object, required): Current GPS location
  - `latitude` (number)
  - `longitude` (number)
- `destinationStopId` (string, optional): Specific stop ID for directions

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `routeId` (string): Route identifier
  - `currentLocation` (object): Current location
  - `destination` (object): Destination location
  - `distance` (string): Distance to destination
  - `estimatedTime` (string): Estimated arrival time
  - `instructions` (array): Turn-by-turn instructions
    - `step` (number): Step number
    - `instruction` (string): Turn instruction text
    - `streetName` (string): Street name
    - `distance` (string): Distance for this step
    - `maneuver` (string): Maneuver type
  - `polyline` (string): Encoded polyline for route
  - `speedLimit` (string, nullable): Current speed limit
  - `nextStop` (object): Next stop information

---

### 29. **POST** `/api/navigation/location/update`
**Purpose**: Update current location for real-time tracking during active navigation.

**Request Fields:**
- `routeId` (string, required): Active route identifier
- `latitude` (number, required): Current latitude
- `longitude` (number, required): Current longitude
- `speed` (number, optional): Current speed in mph/kmh
- `heading` (number, optional): Current heading/bearing
- `timestamp` (string, required): Location timestamp (ISO format)
- `accuracy` (number, optional): GPS accuracy in meters

**Response Fields:**
- `success` (boolean): Update status
- `data`:
  - `locationUpdated` (boolean): Location update confirmation
  - `nextInstruction` (object, nullable): Next navigation instruction if available

---

### 30. **GET** `/api/navigation/arrival-map/{stopId}`
**Purpose**: Get map data and arrival information for a specific stop.

**Request Fields:**
- `stopId` (string, required): Stop identifier (path parameter)
- `currentLocation` (object, optional): Current GPS location

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `stopId` (string): Stop identifier
  - `stopLocation` (object): Stop coordinates
  - `currentLocation` (object): Current location
  - `distance` (string): Distance to stop
  - `estimatedArrival` (string): Estimated arrival time
  - `routePolyline` (string): Route polyline to stop
  - `markers` (array): Map markers
  - `arrivalRadius` (number): Geofence radius for arrival detection

---

## 🔔 Notifications Endpoints

### 31. **GET** `/api/notifications`
**Purpose**: Get user notifications with filtering and pagination support.

**Request Fields (Query Parameters):**
- `type` (string, optional): Filter by type ("urgent", "updates", "all")
- `unread` (boolean, optional): Filter unread notifications only
- `page` (number, optional): Page number
- `limit` (number, optional): Items per page

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `notifications` (array): List of notification objects
    - `notificationId` (string): Notification identifier
    - `title` (string): Notification title
    - `description` (string): Notification description
    - `type` (string): Notification type
    - `icon` (string, nullable): Icon identifier
    - `color` (string): Color code
    - `unread` (boolean): Unread status
    - `createdAt` (string): Creation timestamp
    - `section` (string): Grouping section ("TODAY", "YESTERDAY", etc.)
    - `relatedId` (string, nullable): Related entity ID (stop, route, etc.)
    - `actionUrl` (string, nullable): Deep link URL
  - `unreadCount` (number): Total unread notifications
  - `pagination`: Pagination metadata

---

### 32. **PUT** `/api/notifications/{notificationId}/read`
**Purpose**: Mark a specific notification as read.

**Request Fields:**
- `notificationId` (string, required): Notification identifier (path parameter)

**Response Fields:**
- `success` (boolean): Update status
- `message` (string): Response message

---

### 33. **PUT** `/api/notifications/read-all`
**Purpose**: Mark all notifications as read for the current user.

**Request Fields:**
- None (uses authentication token)

**Response Fields:**
- `success` (boolean): Update status
- `message` (string): Response message
- `data`:
  - `markedCount` (number): Number of notifications marked as read

---

### 34. **DELETE** `/api/notifications/{notificationId}`
**Purpose**: Delete a specific notification.

**Request Fields:**
- `notificationId` (string, required): Notification identifier (path parameter)

**Response Fields:**
- `success` (boolean): Delete status
- `message` (string): Response message

---

## ⚙️ Settings Endpoints

### 35. **GET** `/api/user/settings`
**Purpose**: Get user app settings and preferences.

**Request Fields:**
- None (uses authentication token)

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `navigation`:
    - `defaultMapApp` (string): Default map application
    - `voiceGuidance` (boolean): Voice guidance enabled
  - `sync`:
    - `crmSync` (boolean): CRM sync enabled
    - `lastSync` (string): Last sync timestamp
    - `autoSync` (boolean): Auto-sync enabled
  - `offline`:
    - `offlineAccess` (boolean): Offline access enabled
    - `offlineDataSize` (number): Offline data size in MB
  - `notifications`:
    - `pushEnabled` (boolean): Push notifications enabled
    - `emailEnabled` (boolean): Email notifications enabled
  - `storage`:
    - `used` (number): Storage used in MB
    - `total` (number): Total storage in MB

---

### 36. **PUT** `/api/user/settings`
**Purpose**: Update user app settings and preferences.

**Request Fields:**
- `navigation` (object, optional): Navigation settings
  - `defaultMapApp` (string): Default map app
  - `voiceGuidance` (boolean): Voice guidance
- `sync` (object, optional): Sync settings
  - `crmSync` (boolean): CRM sync
  - `autoSync` (boolean): Auto-sync
- `offline` (object, optional): Offline settings
  - `offlineAccess` (boolean): Offline access
- `notifications` (object, optional): Notification settings
  - `pushEnabled` (boolean): Push notifications
  - `emailEnabled` (boolean): Email notifications

**Response Fields:**
- `success` (boolean): Update status
- `message` (string): Response message
- `data`: Updated settings object

---

### 37. **POST** `/api/user/settings/sync`
**Purpose**: Manually trigger data synchronization with backend/CRM.

**Request Fields:**
- `type` (string, optional): Sync type ("full", "routes", "stops", "profile")

**Response Fields:**
- `success` (boolean): Sync status
- `message` (string): Response message
- `data`:
  - `syncedAt` (string): Sync timestamp
  - `itemsSynced` (number): Number of items synced
  - `syncType` (string): Type of sync performed

---

### 38. **POST** `/api/user/settings/clear-cache`
**Purpose**: Clear app cache and temporary storage.

**Request Fields:**
- `type` (string, optional): Cache type to clear ("all", "images", "routes", "offline")

**Response Fields:**
- `success` (boolean): Clear status
- `message` (string): Response message
- `data`:
  - `clearedSize` (number): Size cleared in MB
  - `remainingSize` (number): Remaining storage in MB

---

## 🔄 Sync & Offline Data Endpoints

### 39. **GET** `/api/sync/pending`
**Purpose**: Get list of pending offline operations that need to be synced.

**Request Fields:**
- None (uses authentication token)

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `pendingOperations` (array): List of pending operations
    - `operationId` (string): Operation identifier
    - `type` (string): Operation type ("stop_completion", "notes", "status_update", etc.)
    - `entityId` (string): Related entity ID
    - `entityType` (string): Entity type ("stop", "route", etc.)
    - `data` (object): Operation data
    - `createdAt` (string): Creation timestamp
    - `retryCount` (number): Number of retry attempts
  - `totalCount` (number): Total pending operations

---

### 40. **POST** `/api/sync/upload`
**Purpose**: Upload offline data and sync pending operations to server.

**Request Fields:**
- `operations` (array, required): Array of operations to sync
  - `operationId` (string): Operation identifier
  - `type` (string): Operation type
  - `data` (object): Operation data
  - `timestamp` (string): Original timestamp

**Response Fields:**
- `success` (boolean): Sync status
- `message` (string): Response message
- `data`:
  - `syncedOperations` (array): Successfully synced operations
  - `failedOperations` (array): Failed operations with errors
  - `totalSynced` (number): Total synced count
  - `totalFailed` (number): Total failed count

---

### 41. **GET** `/api/sync/offline-data`
**Purpose**: Download offline data package for routes and stops to enable offline mode.

**Request Fields (Query Parameters):**
- `routeIds` (array, optional): Specific route IDs to download
- `dateRange` (object, optional): Date range for offline data
  - `startDate` (string): Start date
  - `endDate` (string): End date

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `routes` (array): Route data
  - `stops` (array): Stop data
  - `tasks` (array): Task data
  - `customers` (array): Customer data
  - `lastUpdated` (string): Last update timestamp
  - `packageSize` (number): Package size in MB

---

## 📊 Dashboard & Statistics Endpoints

### 42. **GET** `/api/dashboard/home`
**Purpose**: Get home dashboard data including route progress and upcoming stops.

**Request Fields:**
- `date` (string, optional): Date in YYYY-MM-DD format (default: today)

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `routeProgress`:
    - `totalStops` (number): Total stops
    - `completedStops` (number): Completed stops
    - `remainingStops` (number): Remaining stops
    - `progressPercentage` (number): Progress percentage
  - `upcomingStops` (array): List of upcoming stops
    - `stopId` (string): Stop identifier
    - `title` (string): Stop title
    - `subtitle` (string): Stop subtitle
    - `time` (string): Scheduled time
    - `address` (string): Address
    - `status` (string): Status
    - `statusColor` (string): Status color
    - `isNext` (boolean): Whether this is the next stop
    - `offlineCompleted` (boolean): Whether completed offline
  - `isOffline` (boolean): Whether app is currently offline
  - `activeRoute` (object, nullable): Active route information

---

### 43. **GET** `/api/dashboard/statistics`
**Purpose**: Get user statistics and performance metrics.

**Request Fields (Query Parameters):**
- `period` (string, optional): Time period ("today", "week", "month", "year")
- `startDate` (string, optional): Start date for custom range
- `endDate` (string, optional): End date for custom range

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `period` (string): Statistics period
  - `stops`:
    - `total` (number): Total stops
    - `completed` (number): Completed stops
    - `onTime` (number): On-time completions
    - `onTimePercentage` (number): On-time percentage
  - `routes`:
    - `total` (number): Total routes
    - `completed` (number): Completed routes
    - `averageStopsPerRoute` (number): Average stops per route
  - `distance`:
    - `totalMiles` (number): Total miles traveled
    - `averageMilesPerDay` (number): Average miles per day
  - `time`:
    - `totalHours` (number): Total hours worked
    - `averageHoursPerDay` (number): Average hours per day

---

## 🔍 Search & Filter Endpoints

### 44. **GET** `/api/search/stops`
**Purpose**: Search stops by title, address, or customer name.

**Request Fields (Query Parameters):**
- `query` (string, required): Search query
- `routeId` (string, optional): Filter by route
- `status` (string, optional): Filter by status
- `limit` (number, optional): Result limit

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `results` (array): List of matching stops
  - `totalResults` (number): Total matching results

---

### 45. **GET** `/api/search/routes`
**Purpose**: Search routes by route number, date, or location.

**Request Fields (Query Parameters):**
- `query` (string, required): Search query
- `dateRange` (object, optional): Date range filter
- `status` (string, optional): Filter by status
- `limit` (number, optional): Result limit

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `results` (array): List of matching routes
  - `totalResults` (number): Total matching results

---

## 📱 Additional Utility Endpoints

### 46. **GET** `/api/app/version`
**Purpose**: Check app version and get update information.

**Request Fields:**
- None

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `currentVersion` (string): Current app version
  - `latestVersion` (string): Latest available version
  - `updateRequired` (boolean): Whether update is required
  - `updateUrl` (string, nullable): Update download URL
  - `releaseNotes` (string, nullable): Release notes

---

### 47. **POST** `/api/app/feedback`
**Purpose**: Submit app feedback, bug reports, or feature requests.

**Request Fields:**
- `type` (string, required): Feedback type ("bug", "feature", "general")
- `subject` (string, required): Feedback subject
- `message` (string, required): Feedback message
- `screenshots` (array, optional): Array of screenshot files
- `deviceInfo` (object, optional): Device information

**Response Fields:**
- `success` (boolean): Submission status
- `message` (string): Response message
- `data`:
  - `feedbackId` (string): Feedback identifier

---

### 48. **GET** `/api/app/config`
**Purpose**: Get app configuration and feature flags.

**Request Fields:**
- None

**Response Fields:**
- `success` (boolean): Request status
- `data`:
  - `features`:
    - `offlineMode` (boolean): Offline mode enabled
    - `cameraCapture` (boolean): Camera capture enabled
    - `voiceNavigation` (boolean): Voice navigation enabled
  - `limits`:
    - `maxNoteLength` (number): Maximum note length
    - `maxFileSize` (number): Maximum file upload size
    - `maxAttachmentsPerStop` (number): Maximum attachments per stop
  - `apiEndpoints`:
    - `mapProvider` (string): Map provider name
    - `navigationProvider` (string): Navigation provider name

---

## 📋 Summary

**Total Endpoints: 48**

**Categories:**
- Authentication: 7 endpoints
- User Profile: 2 endpoints
- Route Management: 6 endpoints
- Stop Management: 5 endpoints
- Stop Notes & Documentation: 3 endpoints
- Stop Completion: 2 endpoints
- Schedule & Calendar: 2 endpoints
- Navigation & Location: 3 endpoints
- Notifications: 4 endpoints
- Settings: 4 endpoints
- Sync & Offline Data: 3 endpoints
- Dashboard & Statistics: 2 endpoints
- Search & Filter: 2 endpoints
- Additional Utilities: 3 endpoints

---

## 🔒 Authentication & Security Notes

- All endpoints (except login, OTP verification, and forgot password) require **Bearer Token** authentication in the `Authorization` header.
- Format: `Authorization: Bearer {token}`
- Tokens should be refreshed using the refresh token endpoint before expiration.
- All sensitive data should be transmitted over HTTPS.
- File uploads should use multipart/form-data encoding.
- GPS coordinates should be validated for reasonable ranges.

---

## 📝 Additional Considerations

1. **Pagination**: Most list endpoints support pagination with `page` and `limit` parameters.
2. **Filtering**: Many endpoints support filtering by status, date, or other criteria.
3. **Sorting**: List endpoints may support sorting via `sortBy` parameter.
4. **Error Handling**: All endpoints should return consistent error response format:
   ```json
   {
     "success": false,
     "message": "Error message",
     "errorCode": "ERROR_CODE",
     "errors": { /* field-specific errors */ }
   }
   ```
5. **Rate Limiting**: Consider implementing rate limiting for API endpoints.
6. **Webhooks**: Consider webhook endpoints for real-time updates (route changes, new stops, etc.).

