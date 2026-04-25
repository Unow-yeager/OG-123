## Project OG - Firestore Database Schema

### Collections Overview

```
Database Structure:
- users/
- issues/
- chats/
  - messages/ (subcollection)
- notifications/
- districts/
- admin_logs/
```

---

### 1. USERS Collection

**Path:** `/users/{userId}`

**Document Structure:**

```json
{
  "id": "user_123",
  "email": "user@example.com",
  "name": "John Doe",
  "phone": "+1234567890",
  "profileImage": "https://storage.firebase.com/...",
  "role": "public_user",  // admin, public_user
  "district": "Manhattan",
  "isActive": true,
  "createdAt": Timestamp,
  "lastLogin": Timestamp,
  "metadata": {
    "issuesReported": 5,
    "issuesResolved": 3
  }
}
```

**Indexes:**

- Composite: `role`, `isActive`, `createdAt`
- Single: `email` (unique)
- Single: `district`

**Relationships:**

- Issues: userId → issues.userId
- Chats: userId → chats.userId
- Notifications: userId → notifications.userId

---

### 2. ISSUES Collection

**Path:** `/issues/{issueId}`

**Document Structure:**

```json
{
  "id": "issue_456",
  "userId": "user_123",
  "adminId": "admin_789",  // null initially
  "title": "Pothole on Main Street",
  "description": "Large pothole causing traffic issues...",
  "category": "Infrastructure",  // Infrastructure, Health, Education, Safety, Other
  "district": "Manhattan",
  "status": "open",  // open, in_progress, resolved, closed
  "priority": "high",  // low, medium, high, critical
  "imageUrls": [
    "https://storage.firebase.com/..."
  ],
  "adminReply": "We will fix this next week",
  "createdAt": Timestamp,
  "updatedAt": Timestamp,
  "resolvedAt": Timestamp,
  "views": 45,
  "tags": ["street", "traffic", "infrastructure"],
  "latitude": 40.7128,
  "longitude": -74.0060
}
```

**Indexes:**

- Composite: `userId`, `createdAt` (descending)
- Composite: `status`, `createdAt` (descending)
- Composite: `district`, `status`, `createdAt` (descending)
- Composite: `priority`, `status`
- Composite: `category`, `district`
- Single: `adminId`

**Relationships:**

- User: userId → users.{userId}
- Admin: adminId → users.{adminId}
- Chat: issueId → chats.issueId

---

### 3. CHATS Collection

**Path:** `/chats/{chatId}`

**Document Structure:**

```json
{
  "id": "chat_101",
  "userId": "user_123",
  "adminId": "admin_789",
  "issueId": "issue_456",
  "lastMessage": "Thank you for reporting this issue",
  "lastMessageTime": Timestamp,
  "unreadCount": 2,
  "isActive": true,
  "createdAt": Timestamp
}
```

**Subcollection - Messages:**
**Path:** `/chats/{chatId}/messages/{messageId}`

```json
{
  "id": "msg_201",
  "chatId": "chat_101",
  "senderId": "user_123",
  "senderName": "John Doe",
  "senderImage": "https://storage.firebase.com/...",
  "content": "The pothole is getting worse",
  "mediaUrls": [
    "https://storage.firebase.com/..."
  ],
  "timestamp": Timestamp,
  "readAt": Timestamp,  // null if not read
  "isEdited": false,
  "replyToMessageId": "msg_200"  // for thread support
}
```

**Indexes (Chats):**

- Composite: `userId`, `lastMessageTime` (descending)
- Composite: `adminId`, `lastMessageTime` (descending)
- Single: `issueId`

**Indexes (Messages):**

- Composite: `chatId`, `timestamp` (descending)
- Single: `senderId`

**Relationships:**

- User: userId → users.{userId}
- Admin: adminId → users.{adminId}
- Issue: issueId → issues.{issueId}

---

### 4. NOTIFICATIONS Collection

**Path:** `/notifications/{notificationId}`

**Document Structure:**

```json
{
  "id": "notif_301",
  "userId": "user_123",
  "title": "Issue Update",
  "message": "Your issue #456 has been updated",
  "type": "issue_update",  // issue_update, admin_reply, announcement, new_message
  "relatedId": "issue_456",  // id of related issue, chat, etc.
  "isRead": false,
  "createdAt": Timestamp,
  "data": {
    "deepLink": "/issue_detail/456",
    "icon": "notification_icon"
  }
}
```

**Indexes:**

- Composite: `userId`, `createdAt` (descending)
- Composite: `userId`, `isRead`, `createdAt` (descending)
- Single: `type`

**Relationships:**

- User: userId → users.{userId}
- Issue: relatedId → issues.{relatedId}

---

### 5. DISTRICTS Collection

**Path:** `/districts/{districtId}`

**Document Structure:**

```json
{
  "id": "district_1",
  "name": "Manhattan",
  "state": "New York",
  "population": 1629000,
  "totalIssues": 245,
  "resolvedIssues": 180,
  "latitude": 40.7128,
  "longitude": -74.006
}
```

**Indexes:**

- Single: `name`
- Single: `state`

---

### 6. ADMIN_LOGS Collection

**Path:** `/admin_logs/{logId}`

**Document Structure:**

```json
{
  "id": "log_401",
  "adminId": "admin_789",
  "action": "issue_status_updated",  // issue_status_updated, user_banned, issue_deleted, etc.
  "details": {
    "issueId": "issue_456",
    "oldStatus": "open",
    "newStatus": "in_progress",
    "reason": "Assigned to team"
  },
  "timestamp": Timestamp
}
```

**Indexes:**

- Composite: `adminId`, `timestamp` (descending)
- Single: `action`

---

## Firestore Relationships Diagram

```
Users (1:N) Issues
  └─ User reports multiple issues
  └─ Issue belongs to one user

Users (1:N) Notifications
  └─ User receives multiple notifications

Issues (1:1) Chats
  └─ Each issue has one chat thread

Chats (1:N) Messages
  └─ Chat contains multiple messages

Users (1:N) Admin Logs
  └─ Admin performs multiple actions
```

---

## Data Consistency Rules

### When Creating an Issue:

1. Set `userId` to current user
2. Set `status` to "open"
3. Set `createdAt` to current timestamp
4. Create notification for admins

### When Updating Issue Status:

1. Update `status` field
2. Update `updatedAt` timestamp
3. If resolving: set `resolvedAt` timestamp
4. Create notification for user
5. Log action in admin_logs

### When Creating a Chat:

1. Verify issue exists
2. Set `isActive` to true
3. Set `createdAt` to current timestamp
4. Link to existing issue

### When Sending a Message:

1. Create message in subcollection
2. Update parent chat: `lastMessage`, `lastMessageTime`
3. Increment `unreadCount` if admin→user
4. Create notification if needed

---

## Data Validation Rules

### Users:

- Email: valid email format, unique
- Name: min 2 chars, max 100 chars
- Role: enum (admin, public_user)
- District: must exist in districts collection

### Issues:

- Title: min 5 chars, max 200 chars
- Description: min 10 chars, max 2000 chars
- Category: enum (Infrastructure, Health, Education, Safety, Other)
- Priority: enum (low, medium, high, critical)
- Status: enum (open, in_progress, resolved, closed)
- District: must exist in districts collection

### Messages:

- Content: min 1 char, max 2000 chars
- SenderId: must exist in users collection
- Timestamp: must be recent (< 5 min from now)

### Notifications:

- Type: enum (issue_update, admin_reply, announcement, new_message)
- Title: max 100 chars
- Message: max 500 chars

---

## Performance Optimization

### Query Optimization:

1. Always filter by `userId` first for user-specific queries
2. Use composite indexes for complex filters
3. Limit results: pagination (default: 20 items)
4. Order by indexed fields

### Collection Sizes (Estimated):

- Users: ~100K
- Issues: ~500K
- Messages: ~2M
- Notifications: ~3M

### Indexing Strategy:

- Create composite indexes for frequently combined filters
- Avoid indexing high-cardinality fields unnecessarily
- Monitor index performance and adjust

---

## Batch Operations

### Create Issue with Chat:

```
1. Create issue document
2. Create chat document
3. Create initial system message
4. Create notification for admins
5. Log in activity
```

### Close Issue:

```
1. Update issue status
2. Create final notification
3. Archive related chats
4. Log admin action
```

### Send Bulk Notification:

```
1. Query affected users
2. Create notification docs in batch
3. Track delivery status
```
