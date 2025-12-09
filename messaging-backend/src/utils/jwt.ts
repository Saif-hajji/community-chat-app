import jwt from 'jsonwebtoken';
import { logger } from '@/utils/logger';

export function generateJWT(userId: string): string {
  return jwt.sign(
    { userId },
    process.env.JWT_SECRET!,
    { expiresIn: process.env.JWT_EXPIRES_IN || '7d' }
  );
}

export function verifyJWT(token: string): any {
  try {
    return jwt.verify(token, process.env.JWT_SECRET!);
  } catch (error) {
    logger.error('JWT verification failed:', error);
    throw new Error('Invalid token');
  }
}