// The file menu of the editor (its + tab): a directory tree and a field for new files.
// This replaces the flat list of files in gambit's UI.js.
//
// Click or use the arrow keys and Enter. Paths are relative to the root directory, as in
// the rest of the ui.

(function () {
  const open = new Set();               // the unfolded directories; kept between uses
  const LIBRARY = 'gerbil';             // gerbil's own files

  const join = (dir, name) => dir === '' ? name : dir + '/' + name;
  const dirname = (path) => path.slice(0, Math.max(0, path.lastIndexOf('/')));
  const basename = (path) => path.slice(path.lastIndexOf('/') + 1);
  const inLibrary = (path) => path === LIBRARY || path.startsWith(LIBRARY + '/');

  function element(tag, className, text) {
    const elem = document.createElement(tag);
    elem.className = className;
    if (text !== undefined) elem.textContent = text;
    return elem;
  }

  // the entries of a directory, with the directories first
  function list(dir) {
    const entries = [];
    for (const name of _os_fs.readdirSync('/' + dir)) {
      const path = join(dir, name);
      const stat = _os_fs.statSync('/' + path);
      // the files of code that is linked into repl.js are empty
      if (stat.isFile() && stat.size === 0 && inLibrary(path)) continue;
      entries.push({ name, path, isDir: stat.isDirectory() });
    }
    return entries.sort((a, b) => b.isDir - a.isDir || a.name.localeCompare(b.name));
  }

  // the rows to show: [{ name, path, isDir, depth }]
  function visibleRows(dir = '', depth = 0) {
    return list(dir).flatMap((entry) =>
      [{ ...entry, depth },
       ...(entry.isDir && open.has(entry.path) ? visibleRows(entry.path, depth + 1) : [])]);
  }

  function activeFile(ui) {
    const editor = ui.editor_mux.channels[ui.editor_mux.tg.active_tab_index()];
    return editor ? editor.title : '';
  }

  function fileMenu(ui) {
    const menu = element('div', 'gerbil-files');
    const header = element('div', 'gerbil-files-header');
    const tree = element('div', 'gerbil-files-tree');
    tree.tabIndex = 0;
    menu.append(header, tree);

    let cursor = activeFile(ui);
    for (let dir = dirname(cursor); dir !== ''; dir = dirname(dir)) open.add(dir);

    // a click outside of the menu closes it
    const close = () => document.body.click();

    function edit(path) {
      ui.edit_file(path);
      close();
    }

    function toggle(path) {
      if (!open.delete(path)) open.add(path);
      render();
    }

    function render() {
      tree.replaceChildren(...visibleRows().map((entry) => {
        const row = element('div', 'gerbil-files-row');
        row.style.paddingLeft = 0.6 + entry.depth + 'em';
        row.title = '/' + entry.path;
        row.toggleAttribute('data-dir', entry.isDir);
        row.toggleAttribute('data-open', entry.isDir && open.has(entry.path));
        row.toggleAttribute('data-current', entry.path === cursor);
        row.append(element('span', 'gerbil-files-icon'),
                   element('span', 'gerbil-files-name', entry.name));
        row.addEventListener('click', () => {
          cursor = entry.path;
          if (entry.isDir) toggle(entry.path); else edit(entry.path);
        });
        return row;
      }));
      const current = tree.querySelector('[data-current]');
      if (current) current.scrollIntoView({ block: 'nearest' });
    }

    function onKey(event) {
      const rows = visibleRows();
      const index = rows.findIndex((row) => row.path === cursor);
      const row = rows[index];
      const isOpen = row && row.isDir && open.has(row.path);
      switch (event.key) {
      case 'ArrowDown': cursor = rows[Math.min(index + 1, rows.length - 1)].path; break;
      case 'ArrowUp': cursor = rows[Math.max(index - 1, 0)].path; break;
      case 'ArrowRight': if (row && row.isDir) open.add(row.path); break;
      case 'ArrowLeft':
        if (isOpen) open.delete(row.path);
        else if (dirname(cursor) !== '') cursor = dirname(cursor);
        break;
      case 'Enter':
        event.preventDefault();
        if (row) { if (row.isDir) toggle(row.path); else edit(row.path); }
        return;
      case 'Escape': close(); return;
      default: return;
      }
      event.preventDefault();
      render();
    }

    // the directory that new files go to: the one of the cursor, but not gerbil's own
    function newFileDir() {
      const row = visibleRows().find((row) => row.path === cursor);
      const dir = !row ? '' : row.isDir ? row.path : dirname(row.path);
      return inLibrary(dir) ? '' : dir;
    }

    function showButton() {
      const button = element('button', '', 'New file');
      button.addEventListener('click', showField);
      header.replaceChildren(button);
    }

    function showField() {
      const field = element('input', '');
      const dir = newFileDir();
      field.value = ui.get_unique_file_path(join(dir, 'untitled'));
      field.spellcheck = false;
      field.setAttribute('aria-label', 'Path of the new file');
      field.addEventListener('input', () => field.setCustomValidity(''));
      field.addEventListener('keydown', (event) => {
        event.stopPropagation();
        if (event.key === 'Escape') { showButton(); tree.focus(); }
        if (event.key === 'Enter') create(field);
      });
      const button = element('button', '', 'Create');
      button.addEventListener('click', () => create(field));
      header.replaceChildren(field, button);
      field.focus();
      const start = dir === '' ? 0 : dir.length + 1;
      field.setSelectionRange(start, field.value.lastIndexOf('.'));
    }

    function create(field) {
      let path = field.value.trim().split('/').filter((part) => part !== '').join('/');
      if (path !== '' && !basename(path).includes('.')) path += '.ss';
      const exists = _os_fs.existsSync('/' + path);
      if (path === '' || (exists && _os_fs.statSync('/' + path).isDirectory())) {
        field.setCustomValidity(path === '' ? 'Type a name' : 'This is a directory');
        field.reportValidity();
      } else {
        if (!exists) ui.write_file(path, '');
        edit(path);                     // this only opens it if it exists
      }
    }

    tree.addEventListener('keydown', onKey);
    // the tab closes its menu on a click
    menu.addEventListener('click', (event) => event.stopPropagation());
    showButton();
    render();
    requestAnimationFrame(() => {
      // keep the menu in the window when the + tab is at the right
      const box = menu.parentElement;
      const excess = box.getBoundingClientRect().right - document.documentElement.clientWidth + 8;
      if (excess > 0) box.style.left = -excess + 'px';
      render();                         // scroll to the current file
      tree.focus();
    });
    return menu;
  }

  UI.prototype.get_more_menu_items_editor = function () { return [fileMenu(this)]; };

  UI.prototype.get_unique_file_path = function (base) {
    let path = base + '.ss';
    for (let i = 1; _os_fs.existsSync('/' + path); i++) path = base + i + '.ss';
    return path;
  };
})();
