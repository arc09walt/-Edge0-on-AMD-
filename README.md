Edge0-145B on AMD

A one-press app that wakes the Edge0-145B brain on an AMD Radeon
RX 6800 and opens its chat. Everything runs locally. The server
runs hidden; the only window is the chat, opened in app mode.

Proofed by Songwright.

THE PROOF (2026-11-26)
- The Edge0 engine, shipped NVIDIA-facing, was built for gfx1030
  (RX 6800) and runs the Edge0-145B model: 145B total parameters,
  about 10B active per token, 512 experts.
- Chat decode about 22 tokens/second.
- Fully local - cut the network and it still answers.
- The brain wrote its own chat front-end (EdgeChatApp.ps1,
  included, mended so it runs).

SYSTEM REQUIREMENTS
- Windows 11
- AMD Radeon RX 6800, 16 GB (gfx1030)
- 64 GB system RAM
- Edge0-145B model (Edge0/Edge0-145B-q3k) at D:\Edge0-145B-q3k
- Edge0 engine, HIP build, at D:\edge0\engine-hip
- Strata server at D:\edge0\edge0-strata

FILES
- Start-Edge0.cmd    The launcher. Starts the server hidden if the
                     brain is asleep, waits until it answers, then
                     opens the chat in its own app window.
- Stop-Edge0.cmd     Puts the brain down. Closing the chat window
                     does not stop it.
- make-shortcut.cmd  Runs the shortcut maker.
  make-shortcut.ps1  Plants the Desktop shortcut wearing the icon.
- EdgeChat.cmd       Opens the chat app the brain itself wrote.
  EdgeChatApp.ps1
- edge0-145b-hip.json  The engine config for the AMD road
                     (32,768 context, q4_0 KV cache).
- edge0-app.ico      The app icon.

LICENSES
Engine: Apache 2.0. The model's own license bars selling it or
running it as a service. This is a local proof, not a product.
