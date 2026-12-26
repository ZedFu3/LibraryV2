# LibraryV2 — LUNEX Script Hub UI Library

UI library ala Windows 11 / web modern untuk script hub Roblox.
Hitam keabuan, aksen ungu hemat, animasi halus, simetris 8pt grid.
**Dibangun 1 per 1 fitur — bukan langsung jadi.** Setiap step bisa di-preview dulu sebelum lanjut.

> Status sekarang: **Step 1 — Fondasi (Window Shell + Floating Bar)**.
> Belum ada Tab / Toggle / Slider. Itu step berikutnya, satu per satu.

---

## Roadmap (1 per 1)

| Step | Isi | Status |
|------|-----|--------|
| 1 | Fondasi: `Config` (design token), `Window` (drag/min/max/close), `FloatingBar` (profil + FPS + Ping, auto-hide), preview web | ✅ Selesai |
| 2 | `Tab` + `Sidebar` (navigasi kiri, section FARMING / WORLD) | ⬜ Berikutnya |
| 3 | `Group` / `Section` (card kayak "Gift Boxes") | ⬜ |
| 4 | `AddToggle` (switch ala Windows 11) | ⬜ |
| 5 | `AddSlider` V1 (single) + V2 (range) | ⬜ |
| 6 | `AddDropdown` + `MultiDropdown` | ⬜ |
| 7 | `AddInput` / Textbox / Keybind / Colorpicker | ⬜ |
| 8 | `AddButton` / Notification / Dialog | ⬜ |
| 9 | **Admin Panel** — pilih desain window 1–10+ (tiap desain ada tombol print/preview, lo pilih yang suka) | ⬜ |
| 10 | Polish akhir + bridge executor (nanti, belum sekarang) | ⬜ |

Setiap step: preview web dulu → lo setuju → baru lanjut. Tidak ada yang langsung jadi semua.

---

## Cara lihat preview (paling cepat, tanpa Studio)

Preview web di folder `preview/` adalah **mirror 1:1** dari `Config.lua` —
warna, radius, spacing, dan animasinya sama persis dengan yang akan lo dapat di Roblox.

```bash
cd preview
python3 -m http.server 8000
# buka http://localhost:8000
```

Yang bisa dicoba di preview:
- Drag window dari topbar
- Minimize / Maximize / Close (ada tombol buka lagi)
- Gerakkan mouse menjauh dari floating bar di bawah → dia auto-hide ala macOS
- Dekatkan mouse ke bawah tengah → floating bar muncul lagi (profil + FPS + Ping)

## Cara pakai di Roblox Studio (Rojo + VSCode)

Prasyarat: [Rojo](https://rojo.space/) + plugin Rojo di Studio + VSCode.

```bash
# di root repo
rojo serve
```

Lalu di Studio: plugin Rojo → Connect. Struktur hasil sync:

```
ReplicatedStorage
└── LibraryV2        (dari src/LibraryV2)
StarterPlayerScripts
└── Client           (dari src/Client — contoh pakai)
```

Contoh pakai (Step 1):

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LibraryV2 = require(ReplicatedStorage.LibraryV2)

local gui = Instance.new("ScreenGui")
gui.Name = "LibraryV2Gui"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local window = LibraryV2:CreateWindow(gui, {
	Title = "Christmas Event",
	Subtitle = "Manage Christmas event features",
})
window:Open()
```

## Keputusan desain (biar tidak slop / pasaran)

- **Warna:** hitam keabuan `#0B0B0E` → `#262633`, bukan ungu total kayak foto referensi.
  Ungu `#8B5CF6` cuma buat aksen (item aktif, ikon, tombol utama).
- **Border:** putih transparan 7% ala Windows 11, bukan border tebal.
- **Radius:** window 12, card 10, control 8 — konsisten, tidak bubble.
- **Animasi:** Quint ease-out, open scale 0.96 → 1.0. Hover 0.15s. Floating 0.3s.
- **Floating bar:** pill blur di bawah tengah, auto-hide kalau cursor jauh.
  Isi: avatar player, nama, FPS (hijau/kuning/merah), Ping. Feel macOS, bukan copy 100%.
- **Simetri:** semua spacing kelipatan 4 (4/8/12/16/24/32). Sidebar 224px, topbar 64px.

## Struktur repo

```
default.project.json     Rojo project
aftman.toml              versi Rojo
src/
├── LibraryV2/
│   ├── init.lua         entry point
│   ├── Config.lua       design token (satu sumber kebenaran)
│   └── Components/
│       ├── Window.lua       shell window (Step 1)
│       └── FloatingBar.lua  floating pill (Step 1)
└── Client/
    └── init.client.lua  contoh pakai
preview/                 preview web (mirror Config.lua)
├── index.html
├── style.css
└── app.js
```
