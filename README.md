<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/e9c8d279-1c29-4d29-9257-27cc84a601d7" />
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
- Visual Studio 2022 Build Tools (to build the engine)
- Python 3.12 (for the server)
- About 110 GB free disk

THE LAYOUT
The whole project lives in ONE folder: D:\edge0-amd-interface

  edge0\            Edge0's own repo, cloned here. The engine is
                    built inside it; the server runs from
                    edge0\edge0-strata.
  Edge0-145B-q3k\   The model, fetched here.
  (the files below sit at the top of the folder)

If your folder lives somewhere else, one file names the address:
edge0-145b-hip.json. Update its paths to your home - it is the
only file that needs it. The launchers and the icon script find
themselves wherever the folder sits.

THE ROAD (in order)
1. Make the folder: D:\edge0-amd-interface
2. Fetch the model into it:
     hf download Edge0/Edge0-145B-q3k --local-dir D:\edge0-amd-interface\Edge0-145B-q3k
3. Clone Edge0's repo into it as the edge0 folder:
     git clone https://github.com/Edge0-AI/Edge0 D:\edge0-amd-interface\edge0
4. Build the engine. In edge0\edge0-strata, set
   STRATA_HIP_ARCHS=gfx1030 and STRATA_NO_VISION=1, then run
   tools\hip\build_windows.bat. Unpack the dist zip it produces
   to edge0\engine-hip.
5. Give the server its own Python: in edge0\edge0-strata, make a
   Python 3.12 venv named .venv and install the server
   requirements into it.
6. Drop this package's files at the top of the folder, and copy
   edge0-145b-hip.json into edge0\edge0-strata as well - the
   server reads it from there.
7. Run MAKE-ICON.cmd once. It plants the Desktop shortcut.
8. Press the shortcut. The brain wakes hidden and the chat
   opens. To put the brain down, run Stop-Edge0.cmd - closing
   the chat window does not stop it.

FILES
- MAKE-ICON.cmd      THE ICON SCRIPT. Run it once: it plants the
                     Desktop shortcut wearing the app icon.
- Start-Edge0.cmd    The launcher. Starts the server hidden if
                     the brain is asleep, waits until it
                     answers, then opens the chat in its own
                     app window.
- Stop-Edge0.cmd     Puts the brain down.
- EdgeChat.cmd       Opens the chat app the brain itself wrote.
  EdgeChatApp.ps1
- edge0-145b-hip.json  The engine config for the AMD road
                     (32,768 context, q4_0 KV cache).
- edge0-app.ico      The app icon.

LICENSES
Engine: Apache 2.0. The model's own license bars selling it or
running it as a service. This is a local proof, not a product.
