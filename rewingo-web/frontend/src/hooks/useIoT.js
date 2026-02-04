import { useEffect, useRef } from 'react';

const getWsUrl = () => {
  const base = window.location.origin.replace(/^http/, 'ws');
  return `${base}/iot`;
};

export function useIoT(onMessage) {
  const onMessageRef = useRef(onMessage);
  onMessageRef.current = onMessage;

  useEffect(() => {
    const token = localStorage.getItem('token');
    if (!token) return;
    const url = `${getWsUrl()}?token=${encodeURIComponent(token)}&type=client`;
    const ws = new WebSocket(url);

    ws.onmessage = (event) => {
      try {
        const msg = JSON.parse(event.data);
        onMessageRef.current?.(msg);
      } catch (_) {}
    };

    const ping = setInterval(() => {
      if (ws.readyState === WebSocket.OPEN) ws.send(JSON.stringify({ type: 'ping' }));
    }, 30000);

    return () => {
      clearInterval(ping);
      ws.close();
    };
  }, []);
}
