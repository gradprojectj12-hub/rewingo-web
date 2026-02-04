import { WebSocketServer } from 'ws';
import jwt from 'jsonwebtoken';
import Machine from '../models/Machine.js';

/**
 * IoT WebSocket server: machines and clients connect here for real-time updates.
 * - Machines send: status, location, session events
 * - Clients receive: machine status, session updates
 */
export function setupIoTWebSocket(server) {
  const wss = new WebSocketServer({ server, path: '/iot' });

  const clients = new Map();
  const machines = new Map();

  wss.on('connection', (ws, req) => {
    const url = new URL(req.url || '', `http://${req.headers.host}`);
    const token = url.searchParams.get('token');
    const type = url.searchParams.get('type') || 'client';

    if (type === 'machine') {
      const machineId = url.searchParams.get('machineId');
      if (!machineId) {
        ws.close(4000, 'machineId required');
        return;
      }
      machines.set(machineId, ws);
      ws.machineId = machineId;
      ws.on('message', (data) => handleMachineMessage(ws, data));
      broadcastToClients({ type: 'machine_online', machineId });
      return;
    }

    if (type === 'client' && token) {
      try {
        const decoded = jwt.verify(token, process.env.JWT_SECRET);
        ws.userId = decoded.id;
        if (!clients.has(decoded.id)) clients.set(decoded.id, new Set());
        clients.get(decoded.id).add(ws);
      } catch (e) {
        ws.close(4001, 'Invalid token');
        return;
      }
    }

    ws.on('message', (data) => {
      try {
        const msg = JSON.parse(data.toString());
        if (msg.type === 'ping') ws.send(JSON.stringify({ type: 'pong' }));
      } catch (_) {}
    });

    ws.on('close', () => {
      if (ws.machineId) {
        machines.delete(ws.machineId);
        broadcastToClients({ type: 'machine_offline', machineId: ws.machineId });
      }
      if (ws.userId && clients.has(ws.userId)) {
        clients.get(ws.userId).delete(ws);
        if (clients.get(ws.userId).size === 0) clients.delete(ws.userId);
      }
    });
  });

  async function handleMachineMessage(ws, data) {
    try {
      const msg = JSON.parse(data.toString());
      switch (msg.type) {
        case 'status':
          await Machine.findOneAndUpdate(
            { machineId: ws.machineId },
            { status: msg.status || 'online', lastSeen: new Date(), ...msg.data },
            { upsert: false }
          );
          broadcastToClients({ type: 'machine_status', machineId: ws.machineId, ...msg });
          break;
        case 'session_start':
        case 'session_end':
          broadcastToClients({ type: msg.type, machineId: ws.machineId, ...msg });
          break;
        default:
          broadcastToClients({ type: 'machine_event', machineId: ws.machineId, ...msg });
      }
    } catch (e) {
      console.error('IoT message error:', e.message);
    }
  }

  function broadcastToClients(payload) {
    const data = JSON.stringify(payload);
    wss.clients.forEach((client) => {
      if (client !== wss && client.readyState === 1 && !client.machineId) {
        client.send(data);
      }
    });
  }

  return { wss, broadcastToClients };
}
