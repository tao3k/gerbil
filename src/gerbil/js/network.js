// Network... in the + tab of the prompt: the address and the token of the proxy for sockets.
// They become the environment variables that os/socket.ss reads; see socket-proxy/README.md.
// The token is only kept after a reload if the user wants that.

(function () {
  const KEY = 'gerbil-socket-proxy';
  const env = gerbilPage.env;

  // the browser can forbid storage
  function stored() {
    try { return JSON.parse(localStorage.getItem(KEY)) ?? {}; } catch { return {}; }
  }
  function store(settings) {
    try {
      if (settings) localStorage.setItem(KEY, JSON.stringify(settings));
      else localStorage.removeItem(KEY);
      return true;
    } catch { return false; }
  }

  function use({ url, token }) {
    if (url) {
      env.set('GERBIL_SOCKET_PROXY', url);
      env.set('GERBIL_SOCKET_TOKEN', token);
    } else {
      env.delete('GERBIL_SOCKET_PROXY');
      env.delete('GERBIL_SOCKET_TOKEN');
    }
  }

  // => a message if the address can't be used. Others could read the token without TLS.
  function checkAddress(text) {
    let url;
    try { url = new URL(text); } catch { return 'This isn’t an address like wss://proxy.example.com/'; }
    if (!['ws:', 'wss:'].includes(url.protocol)) return 'The address has to start with wss://';
    if (url.protocol === 'ws:' && !['localhost', '127.0.0.1', '[::1]'].includes(url.hostname)) {
      return 'ws:// is only for this computer. Use wss://, or others can read your token.';
    }
    return '';
  }

  // ask the proxy for the user of the token
  function login(url, token) {
    return new Promise((resolve, reject) => {
      const socket = new WebSocket(url);
      const timer = setTimeout(() => socket.close(), 10000);
      socket.onopen = () => socket.send(JSON.stringify({ token }));
      socket.onmessage = ({ data }) => {
        let answer = {};
        try { answer = JSON.parse(data); } catch { /* another kind of server */ }
        if (typeof answer.user === 'string') resolve(answer.user);
        else reject(new Error(answer.error === 'EACCES' ? 'The proxy doesn’t know this token.'
          : 'This isn’t a socket proxy for Gerbil.'));
      };
      socket.onerror = socket.onclose = () => {
        clearTimeout(timer);
        reject(new Error('The proxy doesn’t answer, or doesn’t allow this page.'));
      };
    });
  }

  let dialog;
  function makeDialog() {
    dialog = document.createElement('dialog');
    dialog.className = 'gerbil-network';
    dialog.setAttribute('aria-labelledby', 'gerbil-network-title');
    dialog.innerHTML = `<form>
      <h2 id="gerbil-network-title">Network</h2>
      <p>A page can’t open sockets, but a socket proxy can do it for Gerbil. The proxy
        <b>can read everything</b> that you send through it, also with HTTPS. Programs that run on
        this page can read the token.</p>
      <label>Address of the proxy
        <input name="url" required placeholder="wss://proxy.example.com/" autocomplete="off" spellcheck="false"></label>
      <label>Token
        <input name="token" type="password" required autocomplete="off"></label>
      <label><input name="keep" type="checkbox"> Remember in this browser</label>
      <div role="status"></div>
      <div class="gerbil-network-buttons">
        <button type="button" name="off">Disconnect</button>
        <button type="button" name="close">Close</button>
        <button type="submit">Connect</button>
      </div>
    </form>`;
    document.body.append(dialog);
    const form = dialog.querySelector('form'), { url, token, keep, off, close } = form.elements;
    const submit = form.querySelector('[type=submit]'), status = dialog.querySelector('[role=status]');
    const say = (text, state = '') => { status.textContent = text; status.dataset.state = state; };
    // the ui takes the keys for the prompt
    for (const name of ['keydown', 'keypress', 'click']) dialog.addEventListener(name, (event) => event.stopPropagation());

    dialog.show_settings = () => {
      const saved = stored();
      url.value = env.get('GERBIL_SOCKET_PROXY') ?? saved.url ?? '';
      token.value = env.get('GERBIL_SOCKET_TOKEN') ?? '';
      keep.checked = saved.token !== undefined;
      off.hidden = !env.has('GERBIL_SOCKET_PROXY');
      url.setCustomValidity('');
      say(off.hidden ? '' : 'Gerbil uses this proxy.');
      dialog.showModal();
    };
    url.addEventListener('input', () => url.setCustomValidity(''));
    close.addEventListener('click', () => dialog.close());
    off.addEventListener('click', () => {
      use({});
      store();
      token.value = '';
      keep.checked = false;
      off.hidden = true;
      say('Gerbil uses no proxy now, and the token is deleted.');
    });
    form.addEventListener('submit', async (event) => {
      event.preventDefault();
      const settings = { url: url.value.trim(), token: token.value.trim() };
      url.setCustomValidity(checkAddress(settings.url));
      if (!form.reportValidity()) return;
      submit.disabled = true;
      say('Connecting…');
      try {
        const user = await login(settings.url, settings.token);
        use(settings);
        const kept = store(keep.checked ? settings : undefined);
        off.hidden = false;
        say(`Connected as ${user}.${keep.checked && !kept ? ' The browser doesn’t let the page remember it.' : ''}`, 'good');
      } catch (exn) {
        say(exn.message, 'bad');
      }
      submit.disabled = false;
    });
  }

  const saved = stored();
  if (saved.token !== undefined && checkAddress(saved.url) === '') use(saved);

  const items = UI.prototype.get_more_menu_items_console;
  UI.prototype.get_more_menu_items_console = function () {
    const network = menu_item('Network…', [], () => {
      if (!dialog) makeDialog();
      dialog.show_settings();
    });
    const [newRepl, ...others] = items.call(this);
    return [newRepl, network, ...others];
  };
})();
