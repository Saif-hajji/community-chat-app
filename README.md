# Community Messenger - Secure Local Messaging Platform

A production-ready, Telegram-like messaging platform with end-to-end encryption, designed for local communities with geofencing capabilities.

## 🚀 Features

### Core Messaging
- **End-to-End Encryption**: Client-side encryption using X25519 + XChaCha20-Poly1305
- **Real-time Messaging**: WebSocket-based instant messaging
- **Message Types**: Text, images, videos, audio, files, location, contacts
- **Read Receipts**: Message delivery and read status tracking
- **Message Reactions**: Emoji reactions to messages
- **Message Editing & Deletion**: Edit sent messages or delete them

### Voice & Video Calls
- **WebRTC Integration**: Peer-to-peer voice and video calls
- **Group Calls**: Multi-party calling support (mesh for small groups)
- **TURN Server Support**: NAT traversal with coturn
- **Call Signaling**: Secure call establishment via WebSocket

### User Management
- **Phone-based Authentication**: OTP verification via SMS
- **Secure Profiles**: Encrypted user profiles with avatars
- **Friend System**: Friend requests and management
- **Blocking**: User blocking and privacy controls
- **Safety Numbers**: Key verification for security

### Groups & Communities
- **Public/Private Groups**: Flexible group creation
- **Geofencing**: Location-based group restrictions
- **Group Roles**: Admin, moderator, member permissions
- **Group Encryption**: Sender key-based group messaging

### Location Features
- **Geofencing**: Community radius restrictions
- **Nearby User Discovery**: Find users within your area
- **Location-based Groups**: Groups tied to specific locations
- **Privacy Controls**: Granular location sharing settings

### Additional Features
- **Dark/Light Theme**: Beautiful UI with theme switching
- **Push Notifications**: FCM/APNs integration
- **Multi-language**: English and Arabic/Tunisian Arabic support
- **File Sharing**: Secure encrypted file transfers
- **Events**: Community event creation and RSVP

## 🏗️ Architecture

### Frontend (Flutter)
- **Framework**: Flutter 3.10+ with Riverpod state management
- **Navigation**: Go Router for type-safe navigation
- **Storage**: Hive for local data, flutter_secure_storage for keys
- **Encryption**: libsodium for cryptographic operations
- **Real-time**: WebSocket integration
- **UI**: Material Design 3 with custom theming

### Backend (Node.js)
- **Framework**: Express.js with TypeScript
- **Database**: SQLite with Prisma ORM
- **Real-time**: WebSocket server for messaging
- **Authentication**: JWT-based auth with OTP verification
- **File Storage**: Local storage with encrypted uploads
- **Rate Limiting**: Redis-based rate limiting
- **Logging**: Winston structured logging

### Security
- **End-to-End Encryption**: All messages encrypted client-side
- **Perfect Forward Secrecy**: Ephemeral key exchange
- **Secure Storage**: Private keys never leave the device
- **Rate Limiting**: Protection against abuse
- **Input Validation**: Comprehensive input sanitization
- **HTTPS**: TLS for all server communications

## 📱 Installation

### Prerequisites
- Flutter SDK 3.10+
- Node.js 18+
- Docker & Docker Compose
- Twilio account (for SMS OTP)

### Backend Setup

1. **Clone and Navigate**
   ```bash
   cd messaging-backend
   ```

2. **Install Dependencies**
   ```bash
   npm install
   ```

3. **Environment Configuration**
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

4. **Database Setup**
   ```bash
   npm run db:push
   npm run db:generate
   ```

5. **Run with Docker**
   ```bash
   docker-compose up -d
   ```

   Or run locally:
   ```bash
   npm run dev
   ```

### Flutter Setup

1. **Navigate to Flutter Project**
   ```bash
   cd flutter-messaging-app
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Code**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the App**
   ```bash
   flutter run
   ```

## 🔧 Configuration

### Environment Variables

#### Backend (.env)
```env
NODE_ENV=development
PORT=3000
DATABASE_URL="file:./dev.db"
JWT_SECRET=your-super-secret-jwt-key
TWILIO_ACCOUNT_SID=your_twilio_sid
TWILIO_AUTH_TOKEN=your_twilio_token
TWILIO_PHONE_NUMBER=your_twilio_number
```

#### Flutter
Update `lib/core/constants/app_constants.dart` with your backend URL:
```dart
static const String baseUrl = 'http://localhost:3000';
static const String wsUrl = 'ws://localhost:3000';
```

## 📚 API Documentation

### Authentication Endpoints

#### Send OTP
```http
POST /api/auth/send-otp
Content-Type: application/json

{
  "phone_number": "+1234567890"
}
```

#### Verify OTP
```http
POST /api/auth/verify-otp
Content-Type: application/json

{
  "phone_number": "+1234567890",
  "otp": "123456",
  "public_key": "base64_encoded_public_key"
}
```

### WebSocket Events

#### Send Message
```json
{
  "type": "message",
  "to": "user_id",
  "data": {
    "content": "encrypted_message_content",
    "messageType": "TEXT"
  }
}
```

#### Receive Message
```json
{
  "type": "new_message",
  "data": {
    "id": "message_id",
    "senderId": "sender_id",
    "content": "encrypted_content",
    "createdAt": "2023-12-01T10:00:00Z"
  }
}
```

## 🔒 Security Implementation

### End-to-End Encryption Flow

1. **Key Generation**: Each user generates X25519 key pair on device
2. **Key Exchange**: Public keys exchanged during registration
3. **Message Encryption**: 
   - Generate ephemeral key pair per message
   - Use X25519 for shared secret
   - Encrypt with XChaCha20-Poly1305
4. **Server Storage**: Only ciphertext stored on server
5. **Message Decryption**: Recipient decrypts using private key

### Security Features

- **Perfect Forward Secrecy**: New ephemeral keys per message
- **Authentication**: Digital signatures for message verification
- **Integrity**: AEAD encryption ensures message integrity
- **Key Verification**: Safety numbers for manual verification
- **Secure Backup**: Encrypted backup with user passphrase

## 🌍 Localization

The app supports multiple languages:
- English (default)
- Arabic/Tunisian Arabic (RTL support)

To add translations:
1. Edit `lib/l10n/app_en.arb` for English
2. Create `lib/l10n/app_ar.arb` for Arabic
3. Run `flutter gen-l10n`

## 🧪 Testing

### Backend Tests
```bash
npm test
```

### Flutter Tests
```bash
flutter test
```

### Integration Tests
```bash
flutter test integration_test/
```

## 📦 Deployment

### Backend Deployment

1. **Build Docker Image**
   ```bash
   docker build -t messaging-backend .
   ```

2. **Deploy with Docker Compose**
   ```bash
   docker-compose -f docker-compose.prod.yml up -d
   ```

3. **Set Up Reverse Proxy**
   Configure Nginx or Caddy for SSL termination

### Flutter Deployment

1. **Build APK**
   ```bash
   flutter build apk --release
   ```

2. **Build iOS**
   ```bash
   flutter build ios --release
   ```

3. **Build Web**
   ```bash
   flutter build web
   ```

## 🚀 Development Roadmap

### Phase 1: Core Features ✅
- [x] Authentication with OTP
- [x] Basic messaging
- [x] End-to-end encryption
- [x] WebSocket real-time
- [x] User profiles

### Phase 2: Enhanced Features 🚧
- [ ] Voice/video calls
- [ ] Group messaging
- [ ] File sharing
- [ ] Push notifications
- [ ] Geofencing

### Phase 3: Advanced Features 📋
- [ ] Newsfeed
- [ ] Events system
- [ ] Advanced moderation
- [ ] Analytics dashboard
- [ ] Multi-device sync

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Telegram**: Inspiration for UI/UX design
- **Signal**: Reference for E2EE implementation
- **Flutter Team**: Amazing cross-platform framework
- **Prisma**: Modern database toolkit
- **libsodium**: Cryptographic library

## 📞 Support

For support and questions:
- Create an issue on GitHub
- Check the documentation
- Join our community Discord

---

**Built with ❤️ for secure, private communication**