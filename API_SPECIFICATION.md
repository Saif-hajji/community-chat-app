# Community Messenger API Specification

## Overview

This document describes the REST API and WebSocket protocol for the Community Messenger platform. All API endpoints use JSON for request/response bodies and implement proper error handling.

## Base URL

```
Development: http://localhost:3000
Production: https://api.yourdomain.com
```

## Authentication

The API uses JWT (JSON Web Tokens) for authentication. Include the token in the `Authorization` header:

```
Authorization: Bearer <jwt_token>
```

## Rate Limiting

All API endpoints are rate-limited to prevent abuse:
- General API: 100 requests per 15 minutes
- OTP endpoints: 3 requests per 5 minutes
- Message endpoints: 30 requests per minute

---

## REST API Endpoints

### Authentication

#### Send OTP
Initiates phone number verification by sending an OTP via SMS.

```http
POST /api/auth/send-otp
```

**Request Body:**
```json
{
  "phone_number": "+1234567890"
}
```

**Response (200 OK):**
```json
{
  "message": "OTP sent successfully",
  "otp": "123456" // Only in development
}
```

**Error Responses:**
- `400 Bad Request`: Invalid phone number
- `429 Too Many Requests`: Too many OTP requests

#### Verify OTP
Verifies the OTP and returns authentication token.

```http
POST /api/auth/verify-otp
```

**Request Body:**
```json
{
  "phone_number": "+1234567890",
  "otp": "123456",
  "public_key": "base64_encoded_public_key"
}
```

**Response (200 OK):**
```json
{
  "message": "OTP verified successfully",
  "token": "jwt_token_here",
  "user": {
    "id": "user_id",
    "phoneNumber": "+1234567890",
    "username": "johndoe",
    "displayName": "John Doe",
    "bio": "Software developer",
    "avatarUrl": "https://example.com/avatar.jpg",
    "phoneVerified": true,
    "isOnline": false,
    "lastSeen": "2023-12-01T10:00:00Z"
  }
}
```

#### Refresh Token
Refreshes an existing JWT token.

```http
POST /api/auth/refresh
```

**Headers:**
```
Authorization: Bearer <old_token>
```

**Response (200 OK):**
```json
{
  "token": "new_jwt_token",
  "user": { /* user object */ }
}
```

#### Logout
Logs out the current user and invalidates the token.

```http
POST /api/auth/logout
```

**Response (200 OK):**
```json
{
  "message": "Logged out successfully"
}
```

### Users

#### Get Current User
Retrieves the current authenticated user's profile.

```http
GET /api/users/me
```

**Response (200 OK):**
```json
{
  "id": "user_id",
  "phoneNumber": "+1234567890",
  "username": "johndoe",
  "displayName": "John Doe",
  "bio": "Software developer",
  "avatarUrl": "https://example.com/avatar.jpg",
  "publicKey": "base64_public_key",
  "isOnline": true,
  "lastSeen": "2023-12-01T10:00:00Z",
  "location": {
    "latitude": 40.7128,
    "longitude": -74.0060,
    "address": "New York, NY"
  },
  "createdAt": "2023-11-01T00:00:00Z",
  "updatedAt": "2023-12-01T10:00:00Z"
}
```

#### Update Profile
Updates the current user's profile information.

```http
PUT /api/users/{userId}
```

**Request Body:**
```json
{
  "username": "newusername",
  "displayName": "New Display Name",
  "bio": "Updated bio",
  "avatarUrl": "https://example.com/new-avatar.jpg"
}
```

**Response (200 OK):**
```json
{
  "id": "user_id",
  "username": "newusername",
  "displayName": "New Display Name",
  "bio": "Updated bio",
  "avatarUrl": "https://example.com/new-avatar.jpg",
  "updatedAt": "2023-12-01T11:00:00Z"
}
```

#### Update Location
Updates the user's location for geofencing features.

```http
POST /api/users/location
```

**Request Body:**
```json
{
  "latitude": 40.7128,
  "longitude": -74.0060,
  "address": "New York, NY"
}
```

**Response (200 OK):**
```json
{
  "message": "Location updated successfully"
}
```

#### Search Nearby Users
Finds users within a specified radius.

```http
GET /api/users/nearby?latitude=40.7128&longitude=-74.0060&radius=5
```

**Query Parameters:**
- `latitude` (float, required): User's latitude
- `longitude` (float, required): User's longitude
- `radius` (float, optional): Search radius in km (default: 5)

**Response (200 OK):**
```json
{
  "users": [
    {
      "id": "user_id",
      "username": "jane_doe",
      "displayName": "Jane Doe",
      "avatarUrl": "https://example.com/avatar2.jpg",
      "isOnline": true,
      "distance": 2.5
    }
  ]
}
```

### Messages

#### Get Messages
Retrieves messages for a chat (direct or group).

```http
GET /api/messages?chatId={chatId}&type=direct&page=1&limit=20
```

**Query Parameters:**
- `chatId` (string, required): Chat ID
- `type` (string, required): `direct` or `group`
- `page` (int, optional): Page number (default: 1)
- `limit` (int, optional): Messages per page (default: 20)

**Response (200 OK):**
```json
{
  "messages": [
    {
      "id": "message_id",
      "senderId": "sender_id",
      "receiverId": "receiver_id",
      "content": "encrypted_content",
      "messageType": "TEXT",
      "mediaUrl": null,
      "mediaType": null,
      "replyToId": null,
      "isEdited": false,
      "isDeleted": false,
      "createdAt": "2023-12-01T10:00:00Z",
      "updatedAt": "2023-12-01T10:00:00Z",
      "sender": {
        "id": "sender_id",
        "username": "sender",
        "displayName": "Sender Name",
        "avatarUrl": "https://example.com/sender.jpg"
      },
      "readReceipts": [
        {
          "userId": "reader_id",
          "readAt": "2023-12-01T10:05:00Z"
        }
      ]
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "hasMore": true
  }
}
```

#### Send Message
Sends a new message (encrypted content).

```http
POST /api/messages
```

**Request Body:**
```json
{
  "receiverId": "receiver_id",
  "content": "encrypted_message_content",
  "messageType": "TEXT",
  "mediaUrl": "https://example.com/file.jpg",
  "mediaType": "IMAGE",
  "replyToId": "message_id_to_reply_to",
  "metadata": {
    "nonce": "base64_nonce",
    "ephemeralPublicKey": "base64_ephemeral_key"
  }
}
```

**Response (201 Created):**
```json
{
  "id": "new_message_id",
  "senderId": "sender_id",
  "receiverId": "receiver_id",
  "content": "encrypted_content",
  "messageType": "TEXT",
  "createdAt": "2023-12-01T10:00:00Z",
  "sender": {
    "id": "sender_id",
    "username": "sender",
    "displayName": "Sender Name",
    "avatarUrl": "https://example.com/sender.jpg"
  }
}
```

#### Mark Message as Read
Marks a message as read by the current user.

```http
POST /api/messages/{messageId}/read
```

**Response (200 OK):**
```json
{
  "message": "Message marked as read"
}
```

#### Delete Message
Deletes a message (soft delete).

```http
DELETE /api/messages/{messageId}
```

**Response (200 OK):**
```json
{
  "message": "Message deleted successfully"
}
```

### Groups

#### Create Group
Creates a new group.

```http
POST /api/groups
```

**Request Body:**
```json
{
  "name": "Group Name",
  "description": "Group description",
  "isPublic": false,
  "maxMembers": 200,
  "latitude": 40.7128,
  "longitude": -74.0060,
  "radius": 5.0,
  "memberIds": ["user_id_1", "user_id_2"]
}
```

**Response (201 Created):**
```json
{
  "id": "group_id",
  "name": "Group Name",
  "description": "Group description",
  "isPublic": false,
  "maxMembers": 200,
  "createdBy": "creator_id",
  "createdAt": "2023-12-01T10:00:00Z",
  "members": [
    {
      "userId": "user_id",
      "role": "ADMIN",
      "joinedAt": "2023-12-01T10:00:00Z",
      "user": {
        "id": "user_id",
        "username": "member",
        "displayName": "Member Name",
        "avatarUrl": "https://example.com/member.jpg"
      }
    }
  ]
}
```

#### Get Group Details
Retrieves group information and members.

```http
GET /api/groups/{groupId}
```

**Response (200 OK):**
```json
{
  "id": "group_id",
  "name": "Group Name",
  "description": "Group description",
  "isPublic": false,
  "maxMembers": 200,
  "memberCount": 15,
  "createdBy": "creator_id",
  "createdAt": "2023-12-01T10:00:00Z",
  "members": [
    {
      "userId": "user_id",
      "role": "ADMIN",
      "joinedAt": "2023-12-01T10:00:00Z",
      "user": {
        "id": "user_id",
        "username": "member",
        "displayName": "Member Name",
        "avatarUrl": "https://example.com/member.jpg",
        "isOnline": true
      }
    }
  ]
}
```

#### Add Group Member
Adds a member to a group.

```http
POST /api/groups/{groupId}/members
```

**Request Body:**
```json
{
  "userId": "user_id_to_add",
  "role": "MEMBER"
}
```

**Response (200 OK):**
```json
{
  "message": "Member added successfully"
}
```

#### Remove Group Member
Removes a member from a group.

```http
DELETE /api/groups/{groupId}/members/{userId}
```

**Response (200 OK):**
```json
{
  "message": "Member removed successfully"
}
```

### Friends

#### Send Friend Request
Sends a friend request to another user.

```http
POST /api/friends/request
```

**Request Body:**
```json
{
  "userId": "user_id_to_add"
}
```

**Response (200 OK):**
```json
{
  "message": "Friend request sent"
}
```

#### Accept Friend Request
Accepts a pending friend request.

```http
POST /api/friends/accept
```

**Request Body:**
```json
{
  "requestId": "friend_request_id"
}
```

**Response (200 OK):**
```json
{
  "message": "Friend request accepted"
}
```

#### Get Friends List
Retrieves the user's friends list.

```http
GET /api/friends
```

**Response (200 OK):**
```json
{
  "friends": [
    {
      "id": "friend_id",
      "username": "friend_username",
      "displayName": "Friend Name",
      "avatarUrl": "https://example.com/friend.jpg",
      "isOnline": true,
      "lastSeen": "2023-12-01T09:30:00Z",
      "friendshipCreatedAt": "2023-11-15T10:00:00Z"
    }
  ]
}
```

#### Block User
Blocks a user.

```http
POST /api/users/block
```

**Request Body:**
```json
{
  "userId": "user_id_to_block"
}
```

**Response (200 OK):**
```json
{
  "message": "User blocked successfully"
}
```

---

## WebSocket Protocol

### Connection

Connect to the WebSocket server with the JWT token as a query parameter:

```
ws://localhost:3000?token=jwt_token_here
```

### Message Format

All WebSocket messages use JSON format:

```json
{
  "type": "message_type",
  "data": { /* message data */ },
  "to": "recipient_id", // For direct messages
  "timestamp": "2023-12-01T10:00:00Z"
}
```

### WebSocket Events

#### Connection Established
```json
{
  "type": "connected",
  "userId": "user_id",
  "timestamp": "2023-12-01T10:00:00Z"
}
```

#### Send Direct Message
```json
{
  "type": "message",
  "to": "recipient_user_id",
  "data": {
    "content": "encrypted_message_content",
    "messageType": "TEXT",
    "mediaUrl": "https://example.com/file.jpg",
    "mediaType": "IMAGE",
    "replyToId": "message_id_to_reply_to",
    "metadata": {
      "nonce": "base64_nonce",
      "ephemeralPublicKey": "base64_ephemeral_key"
    }
  }
}
```

#### Receive Direct Message
```json
{
  "type": "new_message",
  "data": {
    "id": "message_id",
    "senderId": "sender_id",
    "receiverId": "receiver_id",
    "content": "encrypted_content",
    "messageType": "TEXT",
    "createdAt": "2023-12-01T10:00:00Z",
    "sender": {
      "id": "sender_id",
      "username": "sender",
      "displayName": "Sender Name",
      "avatarUrl": "https://example.com/sender.jpg"
    }
  },
  "timestamp": "2023-12-01T10:00:00Z"
}
```

#### Send Group Message
```json
{
  "type": "group_message",
  "data": {
    "groupId": "group_id",
    "content": "encrypted_message_content",
    "messageType": "TEXT",
    "metadata": {
      "nonce": "base64_nonce"
    }
  }
}
```

#### Receive Group Message
```json
{
  "type": "new_group_message",
  "data": {
    "id": "message_id",
    "senderId": "sender_id",
    "groupId": "group_id",
    "content": "encrypted_content",
    "messageType": "TEXT",
    "createdAt": "2023-12-01T10:00:00Z",
    "sender": {
      "id": "sender_id",
      "username": "sender",
      "displayName": "Sender Name",
      "avatarUrl": "https://example.com/sender.jpg"
    },
    "group": {
      "id": "group_id",
      "name": "Group Name"
    }
  },
  "timestamp": "2023-12-01T10:00:00Z"
}
```

#### Typing Indicator
```json
{
  "type": "typing",
  "to": "recipient_user_id",
  "data": {
    "isTyping": true,
    "chatId": "chat_id"
  }
}
```

#### Call Signaling
```json
{
  "type": "call_signaling",
  "to": "recipient_user_id",
  "data": {
    "from": "caller_user_id",
    "signal": {
      "type": "offer",
      "sdp": "webrtc_sdp_offer"
    },
    "callType": "VOICE",
    "callId": "call_id"
  }
}
```

#### Read Receipt
```json
{
  "type": "read_receipt",
  "data": {
    "messageId": "message_id",
    "userId": "reader_user_id",
    "readAt": "2023-12-01T10:05:00Z"
  }
}
```

#### Presence Update
```json
{
  "type": "presence_update",
  "data": {
    "location": {
      "latitude": 40.7128,
      "longitude": -74.0060,
      "address": "New York, NY"
    }
  }
}
```

---

## Error Handling

### HTTP Error Response Format

```json
{
  "error": "Error message",
  "code": "ERROR_CODE",
  "details": {
    "field": "validation error"
  }
}
```

### Common Error Codes

- `400 Bad Request`: Invalid request data
- `401 Unauthorized`: Missing or invalid authentication
- `403 Forbidden`: Insufficient permissions
- `404 Not Found`: Resource not found
- `429 Too Many Requests`: Rate limit exceeded
- `500 Internal Server Error`: Server error

### WebSocket Error Messages

```json
{
  "error": "Error message",
  "code": "ERROR_CODE"
}
```

---

## File Upload

### Upload File
```http
POST /api/upload
Content-Type: multipart/form-data

file: <binary_file_data>
type: "avatar" | "message" | "group"
```

**Response (200 OK):**
```json
{
  "url": "https://example.com/uploads/filename.jpg",
  "filename": "filename.jpg",
  "size": 1024000,
  "mimeType": "image/jpeg"
}
```

### Supported File Types

- **Images**: jpg, jpeg, png, gif, webp (max 10MB)
- **Videos**: mp4, mov, avi, mkv (max 100MB)
- **Audio**: mp3, wav, m4a, ogg (max 50MB)
- **Documents**: pdf, doc, docx, txt, rtf (max 20MB)

---

## Data Models

### User Model
```typescript
interface User {
  id: string;
  phoneNumber: string;
  username?: string;
  displayName: string;
  bio?: string;
  avatarUrl?: string;
  publicKey?: string;
  email?: string;
  emailVerified: boolean;
  phoneVerified: boolean;
  isActive: boolean;
  lastSeen?: string;
  isOnline: boolean;
  latitude?: number;
  longitude?: number;
  locationAddress?: string;
  maxRadius: number;
  privacySettings?: object;
  createdAt: string;
  updatedAt: string;
}
```

### Message Model
```typescript
interface Message {
  id: string;
  senderId: string;
  receiverId?: string;
  groupId?: string;
  content: string; // Encrypted content
  messageType: 'TEXT' | 'IMAGE' | 'VIDEO' | 'AUDIO' | 'FILE' | 'LOCATION' | 'CONTACT' | 'SYSTEM';
  mediaUrl?: string;
  mediaType?: string;
  mediaSize?: number;
  replyToId?: string;
  isEdited: boolean;
  isDeleted: boolean;
  metadata?: object; // Additional encrypted metadata
  createdAt: string;
  updatedAt: string;
}
```

### Group Model
```typescript
interface Group {
  id: string;
  name: string;
  description?: string;
  avatarUrl?: string;
  isPublic: boolean;
  maxMembers: number;
  latitude?: number;
  longitude?: number;
  radius?: number; // Geographic radius for joining
  createdBy: string;
  settings?: object;
  createdAt: string;
  updatedAt: string;
}
```

---

## Security Considerations

1. **End-to-End Encryption**: All message content is encrypted client-side before transmission
2. **Perfect Forward Secrecy**: Each message uses ephemeral keys
3. **Authentication**: JWT tokens with proper expiration
4. **Rate Limiting**: Protection against abuse and DoS attacks
5. **Input Validation**: All inputs are validated and sanitized
6. **HTTPS**: All communications use TLS encryption
7. **Secure Storage**: Private keys never leave the client device

---

## Testing

### Postman Collection

A Postman collection is available with all API endpoints for testing:

[Download Postman Collection](./api-collection.json)

### Example cURL Commands

#### Send OTP
```bash
curl -X POST http://localhost:3000/api/auth/send-otp \
  -H "Content-Type: application/json" \
  -d '{"phone_number": "+1234567890"}'
```

#### Verify OTP
```bash
curl -X POST http://localhost:3000/api/auth/verify-otp \
  -H "Content-Type: application/json" \
  -d '{
    "phone_number": "+1234567890",
    "otp": "123456",
    "public_key": "base64_public_key"
  }'
```

#### Get Messages
```bash
curl -X GET "http://localhost:3000/api/messages?chatId=chat_id&type=direct&page=1&limit=20" \
  -H "Authorization: Bearer jwt_token_here"
```

---

## Version History

- **v1.0.0**: Initial API release with core messaging features
- **v1.1.0**: Added group messaging and file uploads
- **v1.2.0**: Added voice/video calling support
- **v1.3.0**: Added geofencing and location features

---

For more information, contact the development team or check the GitHub repository.