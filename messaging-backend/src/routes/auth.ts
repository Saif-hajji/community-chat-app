import { Router } from 'express';
import { body, validationResult } from 'express-validator';
import { asyncHandler, createError } from '@/middleware/errorHandler';
import { db } from '@/services/database';
import { generateOTP, sendOTP } from '@/services/otp';
import { generateJWT } from '@/utils/jwt';
import { logger } from '@/utils/logger';

const router = Router();

// Send OTP
router.post('/send-otp',
  [
    body('phone_number')
      .isMobilePhone('any')
      .withMessage('Please provide a valid phone number'),
  ],
  asyncHandler(async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const { phone_number } = req.body;

    try {
      // Check rate limiting
      const recentOTPs = await db.oTP.findMany({
        where: {
          phoneNumber: phone_number,
          createdAt: {
            gte: new Date(Date.now() - 5 * 60 * 1000), // Last 5 minutes
          },
        },
      });

      if (recentOTPs.length >= 3) {
        return res.status(429).json({ error: 'Too many OTP requests. Please try again later.' });
      }

      // Check if user exists
      let user = await db.user.findUnique({
        where: { phoneNumber: phone_number },
      });

      // Generate OTP
      const otp = generateOTP();
      const expiresAt = new Date(Date.now() + 10 * 60 * 1000); // 10 minutes

      // Save OTP to database
      await db.oTP.create({
        data: {
          phoneNumber: phone_number,
          code: otp,
          type: 'SMS',
          expiresAt,
        },
      });

      // Send OTP via SMS
      await sendOTP(phone_number, otp);

      logger.info(`OTP sent to ${phone_number}`);

      res.json({
        message: 'OTP sent successfully',
        // In development, return the OTP for testing
        ...(process.env.NODE_ENV === 'development' && { otp }),
      });
    } catch (error) {
      logger.error('Error sending OTP:', error);
      throw createError('Failed to send OTP', 500);
    }
  })
);

// Verify OTP
router.post('/verify-otp',
  [
    body('phone_number')
      .isMobilePhone('any')
      .withMessage('Please provide a valid phone number'),
    body('otp')
      .isLength({ min: 6, max: 6 })
      .isNumeric()
      .withMessage('OTP must be 6 digits'),
    body('public_key')
      .notEmpty()
      .withMessage('Public key is required'),
  ],
  asyncHandler(async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const { phone_number, otp, public_key } = req.body;

    try {
      // Find valid OTP
      const validOTP = await db.oTP.findFirst({
        where: {
          phoneNumber: phone_number,
          code: otp,
          isUsed: false,
          expiresAt: {
            gte: new Date(),
          },
        },
      });

      if (!validOTP) {
        return res.status(400).json({ error: 'Invalid or expired OTP' });
      }

      // Mark OTP as used
      await db.oTP.update({
        where: { id: validOTP.id },
        data: { isUsed: true },
      });

      // Find or create user
      let user = await db.user.findUnique({
        where: { phoneNumber: phone_number },
      });

      if (!user) {
        // Create new user
        user = await db.user.create({
          data: {
            phoneNumber: phone_number,
            displayName: phone_number, // Default display name
            publicKey,
            phoneVerified: true,
            isActive: true,
          },
        });
      } else {
        // Update existing user
        user = await db.user.update({
          where: { id: user.id },
          data: {
            publicKey,
            phoneVerified: true,
            isActive: true,
          },
        });
      }

      // Generate JWT token
      const token = generateJWT(user.id);

      logger.info(`User verified: ${user.id}`);

      res.json({
        message: 'OTP verified successfully',
        token,
        user: {
          id: user.id,
          phoneNumber: user.phoneNumber,
          username: user.username,
          displayName: user.displayName,
          bio: user.bio,
          avatarUrl: user.avatarUrl,
          phoneVerified: user.phoneVerified,
          isOnline: user.isOnline,
          lastSeen: user.lastSeen,
        },
      });
    } catch (error) {
      logger.error('Error verifying OTP:', error);
      throw createError('Failed to verify OTP', 500);
    }
  })
);

// Logout
router.post('/logout',
  asyncHandler(async (req, res) => {
    // In a real implementation, you might want to:
    // 1. Add the token to a blacklist
    // 2. Update user's online status
    // 3. Clean up any session data

    res.json({ message: 'Logged out successfully' });
  })
);

// Refresh token
router.post('/refresh',
  asyncHandler(async (req, res) => {
    const authHeader = req.headers.authorization;
    
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return res.status(401).json({ error: 'No token provided' });
    }

    const token = authHeader.substring(7);
    
    try {
      const decoded = jwt.verify(token, process.env.JWT_SECRET!) as any;
      
      // Verify user still exists and is active
      const user = await db.user.findUnique({
        where: { id: decoded.userId, isActive: true },
        select: {
          id: true,
          phoneNumber: true,
          username: true,
          displayName: true,
          bio: true,
          avatarUrl: true,
          phoneVerified: true,
          isOnline: true,
          lastSeen: true,
        },
      });

      if (!user) {
        return res.status(401).json({ error: 'Invalid token' });
      }

      // Generate new token
      const newToken = generateJWT(user.id);

      res.json({
        token: newToken,
        user,
      });
    } catch (error) {
      return res.status(401).json({ error: 'Invalid token' });
    }
  })
);

export { router as authRoutes };