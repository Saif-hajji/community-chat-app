# 📚 Community Messenger - Complete Project Documentation

Welcome to the Community Messenger project! This is a full-stack, end-to-end encrypted messaging platform built with Flutter, Node.js, and Next.js.

## 📖 Documentation Index

### Getting Started
1. **[README.md](README.md)** - Main project overview and feature list
2. **[DEVELOPMENT_SUMMARY.md](DEVELOPMENT_SUMMARY.md)** - Current development status and achievements
3. **[PROJECT_STATUS.md](PROJECT_STATUS.md)** - Detailed project status report with next steps
4. **[BEFORE_AFTER_ANALYSIS.md](BEFORE_AFTER_ANALYSIS.md)** - Error resolution journey (1000+ → 0)

### Technical Documentation
1. **[.github/copilot-instructions.md](.github/copilot-instructions.md)** - Complete AI agent guide
   - Architecture overview
   - File locations and conventions
   - WebSocket protocol specification
   - Authentication flow
   - Database schema
   - Testing workflows

2. **[API_SPECIFICATION.md](API_SPECIFICATION.md)** - REST API documentation
   - All endpoints
   - Request/response formats
   - Error codes
   - Rate limiting

### Component Setup
- **[flutter-messaging-app/README.md](flutter-messaging-app/README.md)** - Flutter app setup
- **[messaging-backend/README.md](messaging-backend/README.md)** - Node.js backend setup (if exists)
- **[src/README.md](src/README.md)** - Next.js web app setup (if exists)

---

## 🚀 Quick Start

### Option 1: Complete Setup
```bash
# Clone and setup
cd flutter-messaging-app && flutter pub get
cd ../messaging-backend && npm install
cd ../src && npm install

# Start all services
# Terminal 1: Backend
cd messaging-backend && npm run dev

# Terminal 2: Frontend Web
cd src && npm run dev

# Terminal 3: Mobile App
cd flutter-messaging-app && flutter run
```

### Option 2: Just Mobile Development
```bash
cd flutter-messaging-app
flutter pub get
flutter run
```

### Option 3: Just Backend Development
```bash
cd messaging-backend
npm install
npm run dev
```

---

## 📊 Current Status

### ✅ Completed
- [x] Full-stack architecture designed
- [x] Flutter mobile app scaffolding
- [x] Node.js/Express backend setup
- [x] Next.js web frontend structure
- [x] End-to-end encryption implementation
- [x] WebSocket real-time messaging
- [x] User authentication system
- [x] Database schema (Prisma ORM)
- [x] Code generation (Freezed models)
- [x] Analysis (0 compilation errors)
- [x] Version control (Git)

### 🔄 In Progress
- [ ] Advanced filtering
- [ ] Group management
- [ ] WebRTC video/audio calls
- [ ] Push notifications
- [ ] Offline message queuing

### 📅 Coming Soon
- [ ] Integration testing
- [ ] Performance optimization
- [ ] Security audit
- [ ] Deployment pipeline
- [ ] Analytics dashboard

---

## 🏗️ Architecture Overview

```
┌─────────────────────────────────────────────────────┐
│                  Web Frontend                        │
│              (Next.js + shadcn/ui)                  │
│              Port: 3000                             │
└────────────────────┬────────────────────────────────┘
                     │ HTTPS/REST
┌─────────────────────────────────────────────────────┐
│              Backend Server                          │
│          (Express.js + WebSocket)                   │
│      Port: 3000 (HTTP), 3000 (WS)                  │
│      - Authentication (JWT/OTP)                     │
│      - Message routing                              │
│      - Real-time delivery                           │
│      - File uploads                                 │
└────────────────┬──────────────────────────────────┘
                 │ SQL/Prisma
┌─────────────────────────────────────────────────────┐
│            Database (SQLite)                         │
│      - Users, Messages, Groups, Calls              │
│      - Reactions, Read Receipts                     │
│      - Files, Events                                │
└─────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────┐
│          Mobile App (Flutter)                        │
│      - Local encryption (PointyCastle)             │
│      - Hive storage                                 │
│      - Riverpod state management                    │
│      - WebSocket for real-time                      │
└────────────────────┬────────────────────────────────┘
                     │ HTTPS/WS
                     ↓
          [Backend Server]
```

---

## 🔐 Security Architecture

### Encryption Layers
1. **Transport**: HTTPS/WSS (TLS 1.3)
2. **Application**: X25519 + ChaCha20-Poly1305 (E2E)
3. **Storage**: Encrypted Hive database (Flutter)
4. **Authentication**: JWT + OTP via SMS

### Key Management
- Keys generated on device (never transmitted)
- Stored in secure device storage
- Rotated periodically
- Safety numbers for verification

### Privacy
- No message content on server
- Metadata minimized
- Location privacy controls
- User blocking/permissions

---

## 📁 Directory Structure

```
chat_app/
├── .github/
│   ├── copilot-instructions.md          ← AI Agent Guide
│   └── workflows/
├── flutter-messaging-app/               ← Mobile App
│   ├── lib/
│   │   ├── core/
│   │   │   ├── encryption/
│   │   │   ├── storage/
│   │   │   ├── services/
│   │   │   └── theme/
│   │   └── features/
│   └── pubspec.yaml
├── messaging-backend/                   ← Node.js Backend
│   ├── src/
│   │   ├── routes/
│   │   ├── services/
│   │   └── middleware/
│   ├── prisma/
│   │   └── schema.prisma
│   └── package.json
├── src/                                 ← Next.js Web
│   ├── app/
│   ├── components/
│   └── lib/
├── db/                                  ← Database
│   └── custom.db
├── API_SPECIFICATION.md                 ← API Docs
├── README.md                            ← Main Overview
├── PROJECT_STATUS.md                    ← Status Report
├── DEVELOPMENT_SUMMARY.md               ← Summary
└── BEFORE_AFTER_ANALYSIS.md            ← Error Journey
```

---

## 🔧 Technology Stack

### Frontend (Flutter)
- **Framework**: Flutter 3.38.4
- **Language**: Dart 3.10.3
- **State Management**: Riverpod 2.4.9
- **Navigation**: Go Router 12.1.3
- **Encryption**: PointyCastle 3.7.3
- **Storage**: Hive 2.2.3
- **UI**: Cupertino Icons, Lottie, Flutter Animate

### Backend (Node.js)
- **Framework**: Express.js
- **Language**: TypeScript
- **Database**: SQLite + Prisma ORM
- **Real-time**: WebSocket (ws)
- **Authentication**: JWT, Twilio OTP
- **Rate Limiting**: express-rate-limit
- **CORS**: express-cors

### Frontend Web (Next.js)
- **Framework**: Next.js 14+
- **Language**: TypeScript
- **Components**: shadcn/ui
- **Styling**: Tailwind CSS
- **State**: Client-side React

---

## 💻 Development Commands

### Flutter
```bash
cd flutter-messaging-app

# Get dependencies
flutter pub get

# Run app
flutter run

# Generate code
flutter pub run build_runner build

# Analyze code
flutter analyze

# Format code
dart format lib/

# Run tests
flutter test
```

### Node.js Backend
```bash
cd messaging-backend

# Install dependencies
npm install

# Development server
npm run dev

# Build
npm run build

# Generate Prisma client
npm run db:generate

# Apply migrations
npm run db:push
```

### Next.js Web
```bash
cd src

# Install dependencies
npm install

# Development server
npm run dev

# Build for production
npm run build

# Start production server
npm run start
```

---

## 🧪 Testing

### Unit Tests
```bash
# Flutter
cd flutter-messaging-app
flutter test

# Node.js
cd messaging-backend
npm test
```

### Integration Tests
```bash
# WebSocket
npm run test:websocket

# API endpoints
npm run test:api
```

---

## 📝 Environment Setup

### Create `.env` files for Backend

**messaging-backend/.env**
```env
DATABASE_URL="file:./custom.db"
JWT_SECRET="your-secret-key-here"
NODE_ENV="development"
TWILIO_ACCOUNT_SID="your-twilio-sid"
TWILIO_AUTH_TOKEN="your-twilio-token"
TWILIO_PHONE_NUMBER="+1234567890"
ALLOWED_ORIGINS="http://localhost:3000,http://localhost:3001"
```

### Flutter Configuration

Configuration is in `lib/core/constants/app_constants.dart`:
```dart
static const String baseUrl = 'http://localhost:3000';
static const String wsUrl = 'ws://localhost:3000';
```

---

## 🐛 Troubleshooting

### Flutter Pub Issues
```bash
# Clear cache
rm -rf ~/.pub-cache

# Clean and reinstall
flutter clean
flutter pub get
```

### Node.js Issues
```bash
# Clear npm cache
npm cache clean --force

# Reinstall node_modules
rm -rf node_modules package-lock.json
npm install
```

### Database Issues
```bash
# Reset database
rm db/custom.db
npm run db:push
```

---

## 🤝 Contributing

1. Create a feature branch: `git checkout -b feature/your-feature`
2. Commit changes: `git commit -m "Add feature"`
3. Push to branch: `git push origin feature/your-feature`
4. Open a pull request

See `.github/copilot-instructions.md` for detailed conventions.

---

## 📄 License

This project is provided as-is for development and educational purposes.

---

## 📞 Support

- **Questions**: Review the documentation files
- **Issues**: Check the troubleshooting section
- **Architecture**: See `.github/copilot-instructions.md`
- **API Details**: See `API_SPECIFICATION.md`

---

## 🎯 Project Status

**Overall Status**: ✅ **READY FOR DEVELOPMENT**

- ✅ All errors resolved (193 → 0)
- ✅ Code generation working
- ✅ Encryption implemented
- ✅ Architecture documented
- ✅ Version controlled
- ✅ Ready for feature development

---

**Last Updated**: December 9, 2025
**Repository**: Community Messenger
**Maintainers**: Development Team
**Status**: Active Development 🚀
