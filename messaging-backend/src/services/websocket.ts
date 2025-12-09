import { WebSocketServer, WebSocket } from 'ws';
import jwt from 'jsonwebtoken';
import { logger } from '@/utils/logger';
import { db } from '@/services/database';
import { AuthRequest } from '@/middleware/auth';

interface ClientSocket extends WebSocket {
  userId?: string;
  isAlive?: boolean;
}

interface AuthenticatedSocket extends ClientSocket {
  userId: string;
}

export function setupWebSocket(wss: WebSocketServer) {
  // Store connected clients by userId
  const clients = new Map<string, ClientSocket[]>();

  wss.on('connection', async (ws: ClientSocket, req) => {
    logger.info('WebSocket connection attempt');

    // Extract token from query params or headers
    const url = new URL(req.url || '', `http://${req.headers.host}`);
    const token = url.searchParams.get('token') || 
                  req.headers.authorization?.replace('Bearer ', '');

    if (!token) {
      logger.warn('WebSocket connection rejected: No token provided');
      ws.close(1008, 'No token provided');
      return;
    }

    try {
      // Verify JWT token
      const decoded = jwt.verify(token, process.env.JWT_SECRET!) as any;
      
      // Verify user exists and is active
      const user = await db.user.findUnique({
        where: { id: decoded.userId, isActive: true },
        select: { id: true, phoneNumber: true },
      });

      if (!user) {
        logger.warn('WebSocket connection rejected: Invalid user');
        ws.close(1008, 'Invalid user');
        return;
      }

      // Authenticate socket
      const authenticatedWs = ws as AuthenticatedSocket;
      authenticatedWs.userId = user.id;
      authenticatedWs.isAlive = true;

      // Add to clients map
      if (!clients.has(user.id)) {
        clients.set(user.id, []);
      }
      clients.get(user.id)!.push(authenticatedWs);

      logger.info(`WebSocket connected for user: ${user.id}`);

      // Update user online status
      await db.user.update({
        where: { id: user.id },
        data: { isOnline: true, lastSeen: new Date() },
      });

      // Handle heartbeat
      ws.on('pong', () => {
        authenticatedWs.isAlive = true;
      });

      // Handle messages
      ws.on('message', async (data) => {
        try {
          const message = JSON.parse(data.toString());
          await handleWebSocketMessage(authenticatedWs, message, clients);
        } catch (error) {
          logger.error('Error handling WebSocket message:', error);
          ws.send(JSON.stringify({ error: 'Invalid message format' }));
        }
      });

      // Handle close
      ws.on('close', async () => {
        logger.info(`WebSocket disconnected for user: ${user.id}`);
        
        // Remove from clients map
        const userClients = clients.get(user.id);
        if (userClients) {
          const index = userClients.indexOf(authenticatedWs);
          if (index > -1) {
            userClients.splice(index, 1);
          }
          if (userClients.length === 0) {
            clients.delete(user.id);
            // Update user offline status
            await db.user.update({
              where: { id: user.id },
              data: { isOnline: false, lastSeen: new Date() },
            });
          }
        }
      });

      // Send welcome message
      ws.send(JSON.stringify({
        type: 'connected',
        userId: user.id,
        timestamp: new Date().toISOString(),
      }));

    } catch (error) {
      logger.warn('WebSocket connection rejected: Invalid token', error);
      ws.close(1008, 'Invalid token');
    }
  });

  // Heartbeat interval
  const heartbeatInterval = setInterval(() => {
    wss.clients.forEach((ws: ClientSocket) => {
      if (ws.isAlive === false) {
        ws.terminate();
        return;
      }
      ws.isAlive = false;
      ws.ping();
    });
  }, 30000);

  wss.on('close', () => {
    clearInterval(heartbeatInterval);
  });

  // Export clients map for external use
  (wss as any).clients = clients;
}

async function handleWebSocketMessage(
  ws: AuthenticatedSocket,
  message: any,
  clients: Map<string, ClientSocket[]>
) {
  const { type, data, to } = message;

  switch (type) {
    case 'message':
      await handleDirectMessage(ws, data, to, clients);
      break;
    
    case 'group_message':
      await handleGroupMessage(ws, data, clients);
      break;
    
    case 'typing':
      await handleTyping(ws, data, to, clients);
      break;
    
    case 'call':
      await handleCallSignaling(ws, data, to, clients);
      break;
    
    case 'read_receipt':
      await handleReadReceipt(ws, data, clients);
      break;
    
    case 'presence_update':
      await handlePresenceUpdate(ws, data);
      break;
    
    default:
      logger.warn(`Unknown WebSocket message type: ${type}`);
  }
}

async function handleDirectMessage(
  ws: AuthenticatedSocket,
  data: any,
  to: string,
  clients: Map<string, ClientSocket[]>
) {
  try {
    // Save message to database
    const message = await db.message.create({
      data: {
        senderId: ws.userId,
        receiverId: to,
        content: data.content,
        messageType: data.messageType || 'TEXT',
        mediaUrl: data.mediaUrl,
        mediaType: data.mediaType,
        mediaSize: data.mediaSize,
        replyToId: data.replyToId,
        metadata: data.metadata,
      },
      include: {
        sender: {
          select: { id: true, username: true, displayName: true, avatarUrl: true },
        },
        receiver: {
          select: { id: true, username: true, displayName: true, avatarUrl: true },
        },
      },
    });

    // Send to recipient if online
    const recipientClients = clients.get(to);
    if (recipientClients) {
      const messageData = {
        type: 'new_message',
        data: message,
        timestamp: new Date().toISOString(),
      };

      recipientClients.forEach(client => {
        if (client.readyState === WebSocket.OPEN) {
          client.send(JSON.stringify(messageData));
        }
      });
    }

    // Send confirmation to sender
    ws.send(JSON.stringify({
      type: 'message_sent',
      data: message,
      timestamp: new Date().toISOString(),
    }));

    logger.info(`Direct message sent from ${ws.userId} to ${to}`);
  } catch (error) {
    logger.error('Error handling direct message:', error);
    ws.send(JSON.stringify({ error: 'Failed to send message' }));
  }
}

async function handleGroupMessage(
  ws: AuthenticatedSocket,
  data: any,
  clients: Map<string, ClientSocket[]>
) {
  try {
    const { groupId, content, messageType, mediaUrl, mediaType, metadata } = data;

    // Verify user is group member
    const membership = await db.groupMember.findUnique({
      where: {
        groupId_userId: {
          groupId,
          userId: ws.userId,
        },
      },
    });

    if (!membership) {
      ws.send(JSON.stringify({ error: 'Not a member of this group' }));
      return;
    }

    // Save message to database
    const message = await db.message.create({
      data: {
        senderId: ws.userId,
        groupId,
        content,
        messageType: messageType || 'TEXT',
        mediaUrl,
        mediaType,
        metadata,
      },
      include: {
        sender: {
          select: { id: true, username: true, displayName: true, avatarUrl: true },
        },
        group: {
          select: { id: true, name: true },
        },
      },
    });

    // Get all group members
    const groupMembers = await db.groupMember.findMany({
      where: { groupId },
      select: { userId: true },
    });

    // Send to all online group members except sender
    const messageData = {
      type: 'new_group_message',
      data: message,
      timestamp: new Date().toISOString(),
    };

    groupMembers.forEach(member => {
      if (member.userId !== ws.userId) {
        const memberClients = clients.get(member.userId);
        if (memberClients) {
          memberClients.forEach(client => {
            if (client.readyState === WebSocket.OPEN) {
              client.send(JSON.stringify(messageData));
            }
          });
        }
      }
    });

    // Send confirmation to sender
    ws.send(JSON.stringify({
      type: 'group_message_sent',
      data: message,
      timestamp: new Date().toISOString(),
    }));

    logger.info(`Group message sent in ${groupId} by ${ws.userId}`);
  } catch (error) {
    logger.error('Error handling group message:', error);
    ws.send(JSON.stringify({ error: 'Failed to send group message' }));
  }
}

async function handleTyping(
  ws: AuthenticatedSocket,
  data: any,
  to: string,
  clients: Map<string, ClientSocket[]>
) {
  try {
    const recipientClients = clients.get(to);
    if (recipientClients) {
      const typingData = {
        type: 'typing',
        data: {
          userId: ws.userId,
          isTyping: data.isTyping,
          chatId: data.chatId,
        },
        timestamp: new Date().toISOString(),
      };

      recipientClients.forEach(client => {
        if (client.readyState === WebSocket.OPEN) {
          client.send(JSON.stringify(typingData));
        }
      });
    }
  } catch (error) {
    logger.error('Error handling typing indicator:', error);
  }
}

async function handleCallSignaling(
  ws: AuthenticatedSocket,
  data: any,
  to: string,
  clients: Map<string, ClientSocket[]>
) {
  try {
    const recipientClients = clients.get(to);
    if (recipientClients) {
      const callData = {
        type: 'call_signaling',
        data: {
          from: ws.userId,
          signal: data.signal,
          callType: data.callType,
          callId: data.callId,
        },
        timestamp: new Date().toISOString(),
      };

      recipientClients.forEach(client => {
        if (client.readyState === WebSocket.OPEN) {
          client.send(JSON.stringify(callData));
        }
      });
    }
  } catch (error) {
    logger.error('Error handling call signaling:', error);
  }
}

async function handleReadReceipt(
  ws: AuthenticatedSocket,
  data: any,
  clients: Map<string, ClientSocket[]>
) {
  try {
    const { messageId } = data;

    // Update read receipt in database
    await db.messageReadReceipt.upsert({
      where: {
        messageId_userId: {
          messageId,
          userId: ws.userId,
        },
      },
      update: {
        readAt: new Date(),
      },
      create: {
        messageId,
        userId: ws.userId,
        readAt: new Date(),
      },
    });

    // Get message details
    const message = await db.message.findUnique({
      where: { id: messageId },
      select: {
        senderId: true,
        receiverId: true,
        groupId: true,
      },
    });

    if (!message) return;

    // Notify sender
    let recipientId = message.senderId;
    if (message.groupId) {
      // For group messages, notify all members
      const groupMembers = await db.groupMember.findMany({
        where: { groupId: message.groupId },
        select: { userId: true },
      });

      const receiptData = {
        type: 'read_receipt',
        data: {
          messageId,
          userId: ws.userId,
          readAt: new Date().toISOString(),
        },
      };

      groupMembers.forEach(member => {
        if (member.userId !== ws.userId) {
          const memberClients = clients.get(member.userId);
          if (memberClients) {
            memberClients.forEach(client => {
              if (client.readyState === WebSocket.OPEN) {
                client.send(JSON.stringify(receiptData));
              }
            });
          }
        }
      });
    } else {
      // For direct messages, notify the other party
      recipientId = message.senderId === ws.userId ? message.receiverId! : message.senderId;
      
      const recipientClients = clients.get(recipientId);
      if (recipientClients) {
        const receiptData = {
          type: 'read_receipt',
          data: {
            messageId,
            userId: ws.userId,
            readAt: new Date().toISOString(),
          },
        };

        recipientClients.forEach(client => {
          if (client.readyState === WebSocket.OPEN) {
            client.send(JSON.stringify(receiptData));
          }
        });
      }
    }
  } catch (error) {
    logger.error('Error handling read receipt:', error);
  }
}

async function handlePresenceUpdate(ws: AuthenticatedSocket, data: any) {
  try {
    await db.user.update({
      where: { id: ws.userId },
      data: {
        lastSeen: new Date(),
        ...(data.location && {
          latitude: data.location.latitude,
          longitude: data.location.longitude,
          locationAddress: data.location.address,
        }),
      },
    });
  } catch (error) {
    logger.error('Error handling presence update:', error);
  }
}