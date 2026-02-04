const baseURL = import.meta.env.VITE_API_URL || '/api';

async function parseJSON(response) {
  const text = await response.text();
  if (!text || text.trim() === '') {
    throw new Error('Server returned an empty response. Is the backend running?');
  }
  try {
    return JSON.parse(text);
  } catch {
    throw new Error('Invalid response from server. Is the backend running and configured correctly?');
  }
}

const api = {
  defaults: {
    headers: {
      common: {},
    },
  },
  async request(url, options = {}) {
    let r;
    try {
      r = await fetch(baseURL + url, options);
    } catch (err) {
      if (err.message === 'Failed to fetch' || err.name === 'TypeError') {
        throw new Error('Cannot reach server. Is the backend running?');
      }
      throw err;
    }
    const data = await parseJSON(r);
    if (!r.ok) throw new Error(data.message || r.statusText);
    return { data, status: r.status };
  },
  get(url) {
    return api.request(url, {
      headers: {
        ...(api.defaults.headers.common.Authorization && {
          Authorization: api.defaults.headers.common.Authorization,
        }),
      },
    });
  },
  post(url, body) {
    return api.request(url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        ...(api.defaults.headers.common.Authorization && {
          Authorization: api.defaults.headers.common.Authorization,
        }),
      },
      body: JSON.stringify(body || {}),
    });
  },
  patch(url, body) {
    return api.request(url, {
      method: 'PATCH',
      headers: {
        'Content-Type': 'application/json',
        ...(api.defaults.headers.common.Authorization && {
          Authorization: api.defaults.headers.common.Authorization,
        }),
      },
      body: JSON.stringify(body || {}),
    });
  },
  put(url, body) {
    return api.request(url, {
      method: 'PUT',
      headers: {
        'Content-Type': 'application/json',
        ...(api.defaults.headers.common.Authorization && {
          Authorization: api.defaults.headers.common.Authorization,
        }),
      },
      body: JSON.stringify(body || {}),
    });
  },
};

export default api;
