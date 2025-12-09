import twilio from 'twilio';
import { logger } from '@/utils/logger';

const client = twilio(
  process.env.TWILIO_ACCOUNT_SID,
  process.env.TWILIO_AUTH_TOKEN
);

export function generateOTP(): string {
  return Math.floor(100000 + Math.random() * 900000).toString();
}

export async function sendOTP(phoneNumber: string, otp: string): Promise<void> {
  try {
    await client.messages.create({
      body: `Your verification code is: ${otp}`,
      from: process.env.TWILIO_PHONE_NUMBER,
      to: phoneNumber,
    });

    logger.info(`OTP sent to ${phoneNumber}: ${otp}`);
  } catch (error) {
    logger.error('Error sending OTP via Twilio:', error);
    throw new Error('Failed to send OTP');
  }
}

// For development/testing when Twilio is not configured
export async function sendOTPDev(phoneNumber: string, otp: string): Promise<void> {
  logger.info(`DEV OTP for ${phoneNumber}: ${otp}`);
  // In development, you could also log to console or use a mock service
}