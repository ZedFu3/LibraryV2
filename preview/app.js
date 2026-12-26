// LibraryV2 Preview — Step 1 interactions (mirror Window.lua + FloatingBar.lua)
const win = document.getElementById('window');
const topbar = document.getElementById('topbar');
const floating = document.getElementById('floating');
const fpsEl = document.getElementById('fps');
const pingEl = document.getElementById('ping');
const reopenBtn = document.getElementById('reopen');
const stageHint = document.getElementById('stage-hint');

// --- Drag window (mirror UserInputService drag di Window.lua) ---
let dragging = false, startX = 0, startY = 0, baseLeft = 0, baseTop = 0;
topbar.addEventListener('mousedown', (e) => {
  if (e.target.closest('button')) return;
  if (win.classList.contains('maximized')) return;
  dragging = true;
  startX = e.clientX; startY = e.clientY;
  const r = win.getBoundingClientRect();
  baseLeft = r.left; baseTop = r.top;
  win.style.position = 'fixed';
  win.style.left = baseLeft + 'px';
  win.style.top = baseTop + 'px';
  win.style.margin = '0';
});
window.addEventListener('mousemove', (e) => {
  if (!dragging) return;
  win.style.left = (baseLeft + e.clientX - startX) + 'px';
  win.style.top = (baseTop + e.clientY - startY) + 'px';
});
window.addEventListener('mouseup', () => (dragging = false));

// --- Window buttons ---
document.getElementById('btn-min').addEventListener('click', closeWindow);
document.getElementById('btn-close').addEventListener('click', closeWindow);
document.getElementById('btn-max').addEventListener('click', () => {
  win.classList.toggle('maximized');
  win.style.position = ''; win.style.left = ''; win.style.top = '';
});
function closeWindow() {
  win.classList.add('closed');
  reopenBtn.hidden = false;
  stageHint.hidden = false;
}
reopenBtn.addEventListener('click', () => {
  win.classList.remove('closed');
  reopenBtn.hidden = true;
  stageHint.hidden = true;
  win.style.animation = 'none';
  void win.offsetWidth;
  win.style.animation = '';
});

// --- Floating auto-hide (mirror FloatingBar.lua) ---
let floatingHovered = false;
floating.addEventListener('mouseenter', () => { floatingHovered = true; floating.classList.remove('hidden'); });
floating.addEventListener('mouseleave', () => { floatingHovered = false; });
window.addEventListener('mousemove', (e) => {
  if (floatingHovered) return;
  const nearBottom = e.clientY > window.innerHeight - 120;
  const nearCenter = Math.abs(e.clientX - window.innerWidth / 2) < 220;
  floating.classList.toggle('hidden', !(nearBottom && nearCenter));
});

// --- Fake FPS / Ping (di Roblox diambil dari RunService + GetNetworkPing) ---
let frames = 0, last = performance.now();
function tick(now) {
  frames++;
  if (now - last >= 500) {
    const fps = Math.round((frames * 1000) / (now - last));
    fpsEl.textContent = fps + ' FPS';
    fpsEl.style.color = fps >= 50 ? '#34D399' : fps >= 30 ? '#FBBF24' : '#F87171';
    frames = 0; last = now;
  }
  requestAnimationFrame(tick);
}
requestAnimationFrame(tick);
setInterval(() => { pingEl.textContent = (18 + Math.floor(Math.random() * 20)) + ' ms'; }, 1000);
