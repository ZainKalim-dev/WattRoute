# WattRoute - API Endpoints List

Complete list of all API endpoints needed to make the WattRoute application dynamic.

---

## 🔐 Authentication Endpoints

1. `POST /api/auth/login`
2. `POST /api/auth/verify-otp`
3. `POST /api/auth/forgot-password`
4. `POST /api/auth/verify-forgot-password-otp`
5. `POST /api/auth/change-password`
6. `POST /api/auth/refresh-token`
7. `POST /api/auth/logout`

---

## 👤 User Profile Endpoints

8. `GET /api/user/profile`
9. `PUT /api/user/profile`

---

## 🗺️ Route Management Endpoints

10. `GET /api/routes`
11. `GET /api/routes/{routeId}`
12. `GET /api/routes/{routeId}/overview`
13. `POST /api/routes/{routeId}/start`
14. `POST /api/routes/{routeId}/pause`
15. `POST /api/routes/{routeId}/resume`

---

## 🏢 Stop Management Endpoints

16. `GET /api/routes/{routeId}/stops`
17. `GET /api/stops/{stopId}`
18. `PUT /api/stops/{stopId}/status`
19. `PUT /api/stops/{stopId}/tasks/{taskId}`
20. `POST /api/stops/{stopId}/skip`

---

## 📝 Stop Notes & Documentation Endpoints

21. `POST /api/stops/{stopId}/notes`
22. `GET /api/stops/{stopId}/notes`
23. `POST /api/stops/{stopId}/attachments`

---

## ✅ Stop Completion Endpoints

24. `POST /api/stops/{stopId}/complete`
25. `PUT /api/stops/{stopId}/completion-summary`

---

## 📅 Schedule & Calendar Endpoints

26. `GET /api/schedule`
27. `GET /api/schedule/{date}`

---

## 🧭 Navigation & Location Endpoints

28. `GET /api/navigation/route/{routeId}/directions`
29. `POST /api/navigation/location/update`
30. `GET /api/navigation/arrival-map/{stopId}`

---

## 🔔 Notifications Endpoints

31. `GET /api/notifications`
32. `PUT /api/notifications/{notificationId}/read`
33. `PUT /api/notifications/read-all`
34. `DELETE /api/notifications/{notificationId}`

---

## ⚙️ Settings Endpoints

35. `GET /api/user/settings`
36. `PUT /api/user/settings`
37. `POST /api/user/settings/sync`
38. `POST /api/user/settings/clear-cache`

---

## 🔄 Sync & Offline Data Endpoints

39. `GET /api/sync/pending`
40. `POST /api/sync/upload`
41. `GET /api/sync/offline-data`

---

## 📊 Dashboard & Statistics Endpoints

42. `GET /api/dashboard/home`
43. `GET /api/dashboard/statistics`

---

## 🔍 Search & Filter Endpoints

44. `GET /api/search/stops`
45. `GET /api/search/routes`

---

## 📱 Additional Utility Endpoints

46. `GET /api/app/version`
47. `POST /api/app/feedback`
48. `GET /api/app/config`

---

## Summary

**Total Endpoints: 48**

**Breakdown by Category:**
- Authentication: 7 endpoints
- User Profile: 2 endpoints
- Route Management: 5 endpoints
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

