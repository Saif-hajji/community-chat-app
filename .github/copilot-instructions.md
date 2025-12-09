# Community Messenger - Copilot Instructions

This is a full-stack, end-to-end encrypted messaging platform with Flutter mobile, Node.js backend, and Next.js web frontend.

## Architecture Overview

**Three-tier system:**
- **Flutter Mobile App** (`flutter-messaging-app/`): Riverpod state management, local Hive storage, libsodium encryption (X25519 + XChaCha20-Poly1305)
- **Node.js Backend** (`messaging-backend/`): Express.js, WebSocket server (ws), SQLite + Prisma ORM, JWT auth, Twilio OTP
- **Next.js Web** (`src/`): Marketing/admin dashboard using shadcn/ui, Radix UI components, Tailwind CSS
- **Shared Database Schema** (`messaging-backend/prisma/schema.prisma`): Single source of truth for data models

**Key Data Flow:**
1. Client generates X25519 keypair on first run (stored in secure storage)
2. Auth via OTP → JWT token returned
3. Messages encrypted client-side before transmission to backend
4. Backend stores encrypted blobs (cannot decrypt)
5. WebSocket handles real-time delivery (auth validated per connection)

## Critical File Locations

- **Encryption**: `flutter-messaging-app/lib/core/encryption/encryption_service.dart` - uses libsodium for cryptographic ops
- **Backend Entry**: `messaging-backend/src/index.ts` - sets up Express, WebSocket, CORS, rate limiting
- **WebSocket Handler**: `messaging-backend/src/services/websocket.ts` - manages real-time messaging, call signaling
- **Database ORM**: `messaging-backend/prisma/schema.prisma` - User, Message, Group, Call, Call Participant models
- **Auth Middleware**: `messaging-backend/src/middleware/auth.ts` - JWT verification and user context injection
- **Prisma Client**: `messaging-backend/src/services/database.ts` - singleton instance (dev and prod patterns)

## Project-Specific Conventions

### TypeScript Backend
- Path aliases: `@/` maps to `src/`
- Error handling via centralized middleware (`errorHandler` in index.ts)
- Winston logger (`@/utils/logger`) for structured logging
- Rate limiting: 100 req/15min general, 3 req/5min OTP, 30 req/min messages
- Prisma migrations: use `db:push` for dev, `db:migrate` for tracked changes

### Flutter Mobile
- **State Management**: Riverpod providers for auth, chat, calls, groups
- **Local Storage**: Hive for user data/cache, flutter_secure_storage for keys (X25519 keypairs)
- **Navigation**: Go Router with type-safe routes
- **Feature Structure**: `features/{auth,chat,call,groups,profile,events}/` with providers, repositories, UI
- **Encryption**: X25519 key exchange + XChaCha20-Poly1305 (libsodium) - keys never leave device

### Next.js Web
- Path alias: `@/` maps to `src/`
- Component library: shadcn/ui built on Radix UI + Tailwind
- API routes for backend proxy (if needed): `src/app/api/route.ts`
- Uses shared Prisma schema (via symlink or duplication)

## WebSocket Protocol

**Endpoint**: `ws://localhost:3000` (upgrade from HTTP handshake)

**Authentication**: Token in query param or Authorization header
```
ws://localhost:3000?token=<jwt>
ws://localhost:3000 with Authorization: Bearer <jwt>
```

**Message Types** (sent as JSON):
- `type: "message"` - Direct/group message delivery
- `type: "typing"` - Typing indicator
- `type: "read_receipt"` - Message read status
- `type: "call_signal"` - WebRTC SDP/ICE candidates
- `type: "user_online"` / `type: "user_offline"` - Presence updates

**Server maintains in-memory map** of `userId -> WebSocket[]` for multi-device support.

## Authentication Flow

1. **OTP Request**: `POST /api/auth/send-otp` with phone number
   - Twilio sends SMS (dev mode logs to console)
   - Response includes OTP in dev for testing

2. **OTP Verify**: `POST /api/auth/verify-otp` with phone, otp, and public_key (base64)
   - Validates against Twilio/in-memory store
   - Generates JWT payload with userId
   - Stores public_key in User.publicKey for end-to-end verification

3. **Token Usage**: Include in all authenticated requests
   - `Authorization: Bearer <token>`
   - Verified by authMiddleware before route handlers

4. **Token Refresh**: `POST /api/auth/refresh` with current token (if implemented)

## Database Models - Key Relationships

**User** → Messages (sent/received), GroupMember, CallParticipant, Friends, Blocks
**Message** → User (sender), Group, Reactions, ReadReceipts, (optional reply)
**Group** → GroupMember, Messages, Calls, Creator
**Call** → CallParticipant, Group (for group calls)
**Event** → EventParticipant, Creator

**Critical field**: `User.publicKey` (base64 X25519) - required for end-to-end message encryption

## Testing & Development Workflows

**Backend**:
```bash
npm run dev              # tsx watch (auto-reload)
npm run db:generate     # Generate Prisma client after schema changes
npm run db:push         # Apply schema to dev database
npm run build           # TypeScript compilation
npm run test            # Jest (if configured)
```

**Flutter**:
```bash
flutter pub get         # Download dependencies
flutter run             # Run on connected device/emulator
flutter build apk       # Production APK build
```

**Next.js**:
```bash
npm run dev             # Dev server on :3000
npm run build           # Production build
npm run start           # Serve production build
```

**Docker**:
- `messaging-backend/Dockerfile` - Node app container
- `docker-compose.yml` - Orchestrates backend + coturn (TURN server for NAT)

## Common Patterns

### Encryption Pattern (Flutter)
```dart
// Encrypt before sending
final encrypted = await EncryptionService().encryptMessage(text, recipientPublicKey);
// Send encrypted blob to backend
await dio.post('/api/messages', data: encrypted.toJson());
```

### WebSocket Message Handler (Backend)
```typescript
ws.on('message', async (data) => {
  const message = JSON.parse(data);
  // Route by type: message, typing, call_signal, etc.
  // Broadcast to target userId(s) from clients map
});
```

### State Management (Flutter)
```dart
// Use Riverpod providers for reactive state
final chatProvider = StateNotifierProvider((ref) => ChatNotifier(repo));
final messages = ref.watch(chatProvider.select((state) => state.messages));
```

## Key Dependencies

**Backend**: express, ws, jwt, prisma, redis (rate limiting), twilio
**Flutter**: flutter_riverpod, go_router, hive, flutter_secure_storage, libsodium, dio, flutter_webrtc
**Web**: next, shadcn/ui, tailwind, prisma (if shared schema)

## External Services

- **Twilio**: SMS OTP delivery (TWILIO_ACCOUNT_SID, TWILIO_AUTH_TOKEN in env)
- **Firebase Messaging**: Push notifications (flutter app)
- **coturn**: TURN server for WebRTC NAT traversal (port 3478 by default)

## Important Notes

- **No server-side message decryption**: All message content is encrypted client-side; backend stores ciphertext only
- **Rate limiting enforced**: Aggressive on OTP (3/5min) to prevent brute force
- **Secure storage**: Private keys stored in device secure enclave (flutter_secure_storage) - never sent to backend
- **Graceful shutdown**: Backend listens for SIGTERM and closes connections cleanly
- **Multi-device support**: WebSocket map stores array of sockets per userId; presence updates broadcast to all

## Environment Setup

Backend `.env` requires:
- `DATABASE_URL` - SQLite path
- `JWT_SECRET` - Random string for token signing
- `TWILIO_*` - Credentials
- `ALLOWED_ORIGINS` - CORS whitelist
- `NODE_ENV` - "development" or "production"

Flutter: No env file; keys stored securely in app
Web: May inherit backend configuration
