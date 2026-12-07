# DayZ Server Admin: User Manual

**Manual version 1.1** · Program version 1.1 (test) · For Windows 10/11 and Linux

This manual explains everything in DayZ Server Admin: installing it, setting up your first server, letting friends join, and what every tab and button does. You don't need any experience with servers. Words in **bold** are exactly what you see on screen.

---

## Contents

1. [What you need](#1-what-you-need)
2. [Installing the program](#2-installing-the-program)
3. [The first start and the Setup guide](#3-the-first-start-and-the-setup-guide)
4. [The top of the window (always visible)](#4-the-top-of-the-window-always-visible)
5. [Simple and Advanced mode](#5-simple-and-advanced-mode)
6. [Tab 1: Home](#6-tab-1-home)
7. [Tab 2: Mods & updates](#7-tab-2-mods--updates)
8. [Tab 3: New server](#8-tab-3-new-server)
9. [Tab 4: Settings](#9-tab-4-settings)
10. [Tab 5: Logs & health](#10-tab-5-logs--health)
11. [Tab 6: AI helper](#11-tab-6-ai-helper)
12. [Tab 7: Help](#12-tab-7-help)
13. [Advanced tabs 8 to 13](#13-advanced-tabs-8-to-13)
14. [Where your server can run](#14-where-your-server-can-run)
15. [Letting friends join: ports and addresses](#15-letting-friends-join-ports-and-addresses)
16. [Finding your server in DayZ](#16-finding-your-server-in-dayz)
17. [Everyday jobs, step by step](#17-everyday-jobs-step-by-step)
18. [Troubleshooting](#18-troubleshooting)
19. [Questions people ask](#19-questions-people-ask)
20. [Words you will see](#20-words-you-will-see)

---

## 1. What you need

| | Minimum | Better |
|---|---|---|
| **Computer** | Windows 10 or 11, 64-bit, **or** a 64-bit Linux (Ubuntu, Mint, Debian, Fedora, Arch, SteamOS and others) | |
| **Steam account** | One that **owns DayZ**. The server and Workshop mods only download with it. | |
| **Memory (RAM)** for the server | 8 GB free | 12 to 16 GB for big modded maps (Deer Isle, Namalsk, Badlands) |
| **Disk space** | 25 GB for the server and a plain map | 60 GB or more with mods and backups |
| **Internet** | Any home connection | Upload speed matters most for players outside your home |

The server can run **on the same PC you play on**, on **another Windows PC** in your home, or on a **Linux computer or virtual machine (VM)**. See [section 14](#14-where-your-server-can-run).

---

## 2. Installing the program

1. Download **DayZ Server Admin Setup.exe** from the project's **Releases** page.
2. Double-click it. Windows may show **"Windows protected your PC"**, because the program is new and not signed by a company. Click **More info**, then **Run anyway**.
3. Click through the installer:
   - It installs **for your Windows user only**, so it doesn't need admin rights.
   - Tick **Put an icon on the desktop** if you want one.
   - On the last page, **Start DayZ Server Admin now** is ticked.
4. Afterwards you'll find **DayZ Server Admin** in the **Start menu**.

**Without installing:** the release also has a **.zip**. Unzip it anywhere and double-click **DayZ Server Admin.exe**.

**On Linux:** download **DayZ-Server-Admin-x86_64.AppImage** from the same Releases page.
1. Right-click it, then **Properties → Permissions**, and tick **Allow executing file as program**. Or, in a terminal: `chmod +x DayZ-Server-Admin-x86_64.AppImage`.
2. Double-click it, or run `./DayZ-Server-Admin-x86_64.AppImage` in a terminal.
3. If it doesn't start, install FUSE once (Ubuntu 24.04: `sudo apt install libfuse2t64`; older Ubuntu or Mint: `sudo apt install libfuse2`), or start it with `--appimage-extract-and-run` after the file name.

It works on a Linux gaming PC and on the Linux server computer itself. The panel window opens in Chrome, Chromium, Edge or Brave if one is installed, otherwise in your normal browser. Settings are kept in `~/.dayz_panel`.

**When it starts:** a black window (a terminal, on Linux) opens first. Leave it open; it is the program's engine. Then the panel opens in its own window. **Closing the black window closes the panel.**

**Uninstalling:** go to Windows **Settings → Apps**, find **DayZ Server Admin** and click **Uninstall**. Your saved server list and AI settings stay in `C:\Users\<you>\.dayz_panel`, so a reinstall finds them again. Delete that folder by hand if you want them gone.

---

## 3. The first start and the Setup guide

The first time you start the program, the **Setup guide** opens by itself. It walks you through your first server in 6 steps. You can close it at any time and open it again from **Home → Getting started → Open the setup guide**, or from the **Help** tab.

The dots at the top of the guide show where you are. **Back** and **Next** move between steps.

### Step 1: Where will your DayZ server run?

![Setup guide, step 1](docs/images/guide_1_where.png)

Click one of the three choices:

- **On this PC (Windows):** the easiest. This PC has to stay on while people play.
- **On another Windows PC in my home:** you manage it from this PC. That other PC needs one small setup step first.
- **On a Linux computer or virtual machine (VM):** best for a server that runs all the time, for example on a NAS or a spare PC.

### Step 2: Connect

What you see depends on your choice:

**This PC:** only a **Server folder** box, for example `C:\DayZServer\server`. Pick a drive with at least 25 GB free. Press **Connect and continue**.

**Another Windows PC:**

![Setup guide, step 2, another Windows PC](docs/images/guide_2_windows_pc.png)

1. **On that other PC** (once): install DayZ Server Admin there too and start it. On its **Home** tab, scroll down to **Set up this PC as a server PC**, press **Turn on**, and answer **Yes** when Windows asks. It then shows its **address** and **user name**.
2. That PC needs a real **Windows password**. A PIN doesn't work for this. Windows also has to treat your home network as **Private**.
3. **Back on this PC**, fill in **Name**, **Address**, **Windows user**, **Password** and **Server folder on that PC**, then press **Connect and continue**.

**Linux computer or VM:**

![Setup guide, step 2, Linux](docs/images/guide_2_linux.png)

Fill in **Name**, **Address** (for example `192.168.1.60`), **User** and **Password**, then press **Connect and continue**. Don't have a Linux machine yet? Open **"Don't have one yet? How to make a Linux VM"**, or see [section 14](#14-where-your-server-can-run).

The password is only used to connect. **It is never saved.** If a DayZ server is already on that computer, the program finds it and adds it to your list.

### Step 3: Sign in to Steam

![Setup guide, step 3](docs/images/guide_3_steam.png)

Type the **Account name** and **Password** of a Steam account that owns DayZ, then press **Sign in**.

- Steam may send a **Steam Guard code** by email or show it in the Steam app. Type it in **Steam Guard code** and press **Sign in** again straight away; codes expire quickly.
- **Too many wrong tries locks you out for about an hour.** Take your time.
- Your login goes straight to Steam on the server and is not saved by the program.

### Step 4: Build the server

![Setup guide, step 4](docs/images/guide_4_build.png)

Pick the **Map**, type a **Server name** (what players see in the server list) and **Max players**. Then press **Open the builder with these**. It opens tab **3. New server** with your choices filled in; press **Build the server** there. Building takes **10 to 40 minutes**, because the DayZ server alone is about 6 GB.

While it builds, open the guide again from **Home** to read the last two steps. Already have a server? Just press **Next**.

### Step 5: Let friends in: open the ports

![Setup guide, step 5](docs/images/guide_5_ports.png)

This step shows the exact ports for your server and how to forward them on your router. The full explanation is in [section 15](#15-letting-friends-join-ports-and-addresses).

### Step 6: Find your server in DayZ

![Setup guide, step 6](docs/images/guide_6_find_in_dayz.png)

How you and your friends join. See [section 16](#16-finding-your-server-in-dayz).

Press **Finish** to close the guide.

---

## 4. The top of the window (always visible)

![Top of the window](docs/images/00_top_bar.png)

### The Server row

| Item | What it does |
|---|---|
| **Working on** | Picks the server that **every tab works on**. The list shows all your servers, plus **+ Add a server...** and **+ Add a Windows server PC on my network...**. Changing it doesn't log in by itself; you pick first, then log in. |
| **Address** | The server computer's network address (for example `192.168.1.60`). **This PC** shows "This PC". |
| **User** | The user name you log in with on that computer. |
| **Password** | Only for logging in, **never saved**. Not needed for **This PC** or for a key-file login. |
| **Connect / Connected** | Logs in. Once logged in, it shows **Connected** in green. After logging in, the program looks for DayZ servers on that computer and adds any it finds to the list. |
| **Practice mode (change nothing)** | When ticked, every button **shows what it would do** without changing anything. A safe way to learn. A red banner reminds you while it's on. |
| **Advanced tools** | Shows tabs 8 to 13 and extra options. **Off** by default. See [section 5](#5-simple-and-advanced-mode). |

### The Steam row

**Account name**, **Password**, **Guard code** and **Sign in** sign the *server* in to Steam (an account that owns DayZ). You need this once per server, to download the DayZ server and Workshop mods. The badge on the right shows the result (**Not checked**, signed in, or the problem).

### Time

A clock in the time zone you pick. Restart schedules and logs use it.

---

## 5. Simple and Advanced mode

**Simple mode** (the default) shows only the 7 tabs most people need:

> 1. Home · 2. Mods & updates · 3. New server · 4. Settings · 5. Logs & health · 6. AI helper · 7. Help

Tick **Advanced tools** at the top to also show:

> 8. Shop · 9. Map & placement · 10. History & undo · 11. Command window · 12. Give items · 13. Remote access

Tabs marked with a green **Expansion** badge only work on servers that use the **DayZ Expansion** mods (Market for the shop and money, Core for restart warnings). Advanced mode also shows extra controls inside the normal tabs, for example the per-server buttons inside **Server profiles**.

Your choice is remembered next time.

---

## 6. Tab 1: Home

![Home tab](docs/images/01_home.png)

### Server status

The card at the top shows the server picked in **Working on**, with its type and address, and whether it's running.

| Button | What it does |
|---|---|
| **Status** | Asks the server whether it's running, and shows any problem. |
| **Start** | Starts the DayZ server. |
| **Stop** | Saves the world, then stops the server. Players are disconnected. |
| **Restart** | Stop, then Start. Use it after changing settings or mods. |
| **Health check** | A quick checkup of the server and its computer, with a short report of anything wrong. |
| **Make a backup** | Saves a copy of the server's files now, before you try something risky. |

On Linux servers this card also has **Refresh**.

### Getting started

A five-step checklist for new users, with links to the right tabs, and the **Open the setup guide** button. It shows in Simple mode; with **Advanced tools** on it's hidden (the guide is still in the **Help** tab).

### Server profiles

A **profile** is a server this program looks after: where it lives and how to log in. Each one shows as a single line. Click the line, or **edit**, to open it.

| Field | Meaning |
|---|---|
| **Name** | Your name for it, for example "Deer Isle server". |
| **Players on it?** | **Yes: real server (asks before changes)** means the program and the AI helper ask before every change. **No: test or new server** means it can change things more freely. |
| **System** | **Windows** or **Linux**. |
| **Address** | The computer's address. `127.0.0.1` means this PC. |
| **User** | The login user on that computer. |
| **Login** | **This PC (no login)**, **Password** (typed each time, never saved) or **Key file** (an SSH key, so no password is needed). |
| **Home folder** | The user's home folder on that computer. Usually filled in for you. |
| **Server folder** | Where the DayZ server is or will go. On Windows, the full path, for example `C:\DayZServer\server`. |
| **Mission** | The map's mission folder, for example `dayzOffline.chernarusplus`. |
| **Service** | Linux only: the name of the system service that runs the server (usually `dayz`). |
| **Game port** | The port players connect to. Default **2302**. Give each server on the same computer its own: 2302, 2402, 2502... |

Buttons inside a profile:

| Button | What it does |
|---|---|
| **Test connection** | Tries to log in and only looks. Changes nothing. |
| **Remove from list** | Takes the profile off this list. **The server and its files stay where they are.** |
| **Delete server and its files** | Stops the server and deletes its folder, after confirming. **This can't be undone.** Your other servers aren't touched. |

Buttons under the list:

| Button | What it does |
|---|---|
| **Add profile** | Adds an empty profile to fill in. |
| **Add a Windows server PC** | A short form for another Windows PC on your network (see [section 14](#14-where-your-server-can-run)). |
| **Save profiles** | Saves the list. **Nothing is kept until you press this.** |
| **Reload** | Throws away unsaved edits and reloads the list. |

With **Advanced tools** on, each profile also has its own control buttons. Windows servers get **Install steamcmd**, **Install / update DayZ server**, **Prepare server folder**, **Start with Windows: on/off**, **Use the panel's own Python** and **Sign in to Steam on this server**. Most people never need these, because **3. New server** does them all for you.

### Set up this PC as a server PC

*Only needed on the computer that runs the server, when you manage it from a different PC. On Linux it installs and turns on the OpenSSH server instead (see [section 14](#c-on-this-linux-pc)).*

| Button | What it does |
|---|---|
| **Check** | Shows whether remote management is on, plus this PC's **address** and **user name**, which you type in on the other PC. |
| **Turn on** | Switches on Windows' own **OpenSSH Server** and allows your **home network only** (Private networks) through the firewall. Windows asks for admin permission once. |
| **Turn off** | Switches it off again and removes the firewall rule. |

### Automatic restarts and warnings

*Linux servers.* Restarts the server on a schedule and can warn players on screen first. It runs on the server itself, so it keeps working when this program is closed.

- **Restart the server automatically?** Choose **every 1, 2, 3, 4, 6, 8, 12 or 24 hours** starting at a time, or **at these times**.
- **Times below are in** sets the time zone for the schedule.
- **Warn players before each restart**, **Warn this many minutes before** (for example `15, 5, 1`) and **Warning message** (`{minutes}` becomes the minutes left, `{time}` the restart time). The on-screen warnings need **DayZ Expansion Core**; the restarts themselves need no mod.
- **Look for the old schedule** checks whether the server already restarts on a schedule made outside this program, so it doesn't restart twice.
- **Save and apply** turns it on. It only restarts a server that is running, so a server you stopped on purpose stays stopped. Warnings start working after the next restart.

### New here?

A reminder of three things: **Practice mode** is safe, every save makes a backup that **History** can undo, and trader changes only show after a restart (players must close DayZ completely and rejoin).

---

## 7. Tab 2: Mods & updates

![Mods & updates tab](docs/images/02_mods_updates.png)

Install and update the DayZ server and Workshop mods, and set the order mods load in. **The server is stopped while files change, backed up, and started again if it was running.**

### On a Windows server

| Item | What it does |
|---|---|
| **Install steamcmd** | Installs Valve's free download tool. Done once; **New server** does it for you. |
| **Install / update DayZ server** | Downloads or updates the DayZ server program. |
| **Steam account / Steam password / Steam Guard code**, then **Sign in to Steam on this server** | Signs the server in to Steam. Needed before downloads. |
| **Check mods and updates** | Compares the server and every mod with Steam. Only reads. |
| **Update everything that needs it** | Updates whatever **Check** found out of date. |
| **Workshop link or number** + **Install mod** | Installs a Workshop mod. Paste the link (`https://steamcommunity.com/sharedfiles/filedetails/?id=...`) or just the number. **Folder (optional)** sets its folder name. Tick **server-side only (-servermod)** for mods players must *not* have. |
| **Load order -mod=** | One mod per line; the top one loads first. **-servermod=** is the same for server-only mods. |
| **Show load order** | Reads the current order from the server. |
| **Save load order** | Saves it to the start file. Tick **restart if running** to apply it now. |

### On a Linux server

| Card | What it does |
|---|---|
| **Check for updates** (**Check now**) | Compares the DayZ server build and every mod with Steam. Only reads; takes a minute or two. |
| **Steam login for mod downloads** | Steam account, password and Guard code, then **Sign in to Steam**. Then tick the items to update and press **Update selected**. |
| **Install a mod** | **From the Steam Workshop:** paste the link and press **Look up**, check it's the right mod, then **Install**. **From my PC:** a **Zip file of the mod** (the zip must contain the mod's `addons` folder, and usually a `keys` folder). Set the **Folder name on the server** and **Who needs it**: **Players need it too (-mod)** or **Server only (-servermod)**. |
| **Load order** | **Load current order from the server**, then drag mods up or down. Frameworks such as **Community Framework (CF)** and **Dabs Framework** go at the top. A new mod shows as **NEW**. |

> **Tip:** Many mods only create their settings files after the server has started once with them. After installing a mod, restart, then open **4. Settings → Mod settings**.

---

## 8. Tab 3: New server

![New server tab](docs/images/03_new_server.png)

The **New server wizard** builds a complete DayZ server from an empty folder. That means steamcmd, the DayZ server, the map and its mods, the mission files, `serverDZ.cfg`, the start file, the firewall rules and the first start. On Linux it also makes a system service that starts the server when the computer boots.

| Field | What to put |
|---|---|
| **Server** | Which server to build. Pick one of your profiles, or **New Windows server...** / **New Linux server...** to make one here (extra fields appear: Name, Address, User, key file, Server folder, Game port, Service name). |
| **Map** | **Chernarus**, **Livonia**, **Sakhal**, **Badlands (Nasdara)**, **Namalsk (regular)**, **Namalsk (hardcore)**, **Banov**, **Deer Isle**, or **Other map (type it in)**. The line under it explains the map: whether players need extra downloads and which mission it uses. |
| **Mission zip (if the map needs one)** | Only for maps whose mission files aren't downloaded automatically. The map's note tells you. |
| **Server name (in the server list)** | What players see in the DayZ launcher. |
| **Max players** | For example 20, 40 or 60. More players need more memory. |
| **Join password (empty = open)** | Leave empty for a public server, or set one so only friends can join. |
| **Admin password** | For in-game admin tools and RCon. Pick a strong one. |
| **Extra Workshop mods (numbers or links)** | Any extra mods, separated by commas or spaces. The map's own mods are added for you. |
| **Steam account (owns DayZ)**, **Steam password (first time only)**, **Steam Guard code** | Needed for the downloads. The password is only used once and not saved. |
| **Yes, replace this server's setup (if it already has one)** | Only tick this if the folder already has a server you want to replace. The old files are backed up first. |
| **Build the server** | Starts the build. A log shows each step. |

**If a step fails:** read the red message, fix the cause (for example the Steam Guard code), and press **Build the server** again. Steps that already finished are quick the second time.

**At the end**, the build lists the **ports to forward** and the **Workshop items players need**.

> **Example:** a Deer Isle server called "Friday Night Deer Isle" for 30 players: pick **Map → Deer Isle**, type the name, set **Max players** to 30, sign in to Steam and press **Build the server**. Deer Isle is big, so give it 30 to 40 minutes.

---

## 9. Tab 4: Settings

![Settings tab](docs/images/04_settings.png)

Change the server's settings files. **A backup is made every time you save**, and you can undo it in **10. History & undo**. Most changes need a **Restart**.

### Settings files

1. **Where:** **Server folder** (`serverDZ.cfg`, start file), **Mod settings (profiles)** or **Mission (loot, spawns)**.
2. **File:** pick the file, then press **Open**.
3. Change it in the box. For `.json` files, the program checks the file is still valid before saving.
4. Press **Save (makes a backup)**.

Common changes in `serverDZ.cfg`:

| Setting | Meaning |
|---|---|
| `hostname` | Server name in the list |
| `password` | Join password (empty = open) |
| `passwordAdmin` | Admin password |
| `maxPlayers` | Player slots |
| `serverTimeAcceleration` | How fast time passes (for example 4 = 4 times faster) |
| `serverNightTimeAcceleration` | Extra speed at night, so nights are shorter |
| `disable3rdPerson` | `1` = first person only |

### Mod settings

Edit a mod's settings without hunting for files:

1. **Pick a mod**, or use **Search by file name**.
2. Click a file on the left.
3. Change a value. **Rest the mouse on a setting** to see what it does.
4. Press **Save**.

**Advanced: edit as plain text** shows the raw file. **Refresh** re-reads the list.

### Trader stock *(Expansion Market servers)*

- **Stock per item**, **Check what would change**, then **Restock all traders** refills every trader to the amount you set.
- **Advanced: static stock**: **Check how many items**, then **Make all items static stock** makes stock infinite. Prices then stop changing with stock. Try the restock first.

### What new characters start with

Edits the starting-gear file the server uses (named in `cfggameplay.json`). **Reload from server** reads it, and **Save** writes it. It applies to fresh spawns and respawns after the next restart; items players already carry aren't changed. **Advanced: edit raw text** shows the file itself.

---

## 10. Tab 5: Logs & health

![Logs & health tab](docs/images/05_logs_health.png)

### Disk space and crash files

DayZ on Linux often crashes while closing. That happens after the world is saved, so nothing is lost, but Ubuntu can keep a **10 GB memory dump** of every crash and fill the drive.

- **Check** shows free space and how much the dumps and old crash reports use.
- **Clean up** deletes those dumps and old crash reports. **Never** your world, mods or settings. It also switches the dumps off for the DayZ service. If it asks, type the server's **sudo password** (never saved).

### Server log *(Windows servers)*

**Refresh** shows the end of the server's log. **Show script errors only** filters to script errors, the usual sign of a broken or outdated mod. Tick **refresh every 10 seconds** to keep it live.

### Live log *(Linux servers)*

What the server is doing right now. It refreshes every 3 seconds while the tab is open.

- **Log:** **Server log (RPT)**, with errors and mod messages, or **Player / admin log (ADM)**, with joins, kills and chat.
- **Lines:** how many lines to show (200 to 5000).
- **Only lines containing:** a filter, for example a player's name or `error`.
- **Live / Follow the newest line**, **Refresh now**, **Copy all** (to paste into a message or the AI helper).

### Health: CPU, memory, network, players and temperatures

Graphs for every connected server, checked every 10 seconds. **Graphs show the last** 10 minutes, 30 minutes or 2 hours. Point at a graph to read the value at that time. **Pause** stops the graphs moving. The program keeps recording for 15 minutes after you leave the tab.

---

## 11. Tab 6: AI helper

![AI helper tab](docs/images/06_ai_helper.png)

Ask questions or give jobs in plain words, for example:

- *"Are my mods up to date?"*
- *"Why did my server crash?"*
- *"Set max players to 40."*
- *"Install the Code Lock mod."*
- *"Set up a Namalsk server."*

The AI reads your server's status, logs and settings, and can make changes **with your permission**.

### Chat area

| Item | What it does |
|---|---|
| **On / Off** badge | Whether the AI is running, and a status line. |
| **Works on** | Which server it works on: normally **The server in 'Working on'**, or a specific one. |
| **Turn off (frees the graphics card)** | Stops the local AI so the graphics card is free for gaming. It also turns off by itself when you close the program. |
| Message box, **Send** (or Enter) | Type your question or job. |
| **Yes, do it / No** | Shown before a change when the permission is **Ask me first**. Read it, then decide. |
| **New chat** | Starts over, so the AI forgets the conversation. |

### AI helper settings

**Where the AI runs:**

| Choice | Cost | Notes |
|---|---|---|
| **On this PC (free, private, uses the graphics card)** | Free | Runs on your own PC. Nothing goes to the internet except Steam and mod downloads. |
| **My ChatGPT plan (Sign in with ChatGPT; Plus or Pro)** | Your plan | Press **Sign in with ChatGPT** and log in in the browser. Needs a paid plan (Plus or Pro). **Sign out** removes the login. |
| **Claude (with a Claude API key, paid per use)** | Pay per use | Paste a key from console.anthropic.com, press **Save key**, then **Load models**. |
| **OpenAI (with an OpenAI API key, paid per use)** | Pay per use | Paste a key from platform.openai.com, press **Save key**, then **Load models**. |

**How much graphics memory may it use?** (local only). Pick the line that matches your graphics card's memory (VRAM). The program shows **Graphics found on this PC** and suggests one.

| Graphics memory | Model |
|---|---|
| No graphics card / keep it free (CPU, slow) | qwen3.5:2b |
| 2 GB | qwen3.5:0.8b |
| 4 GB (recommended minimum) | qwen3.5:2b |
| 6 GB | qwen3.5:4b |
| 8 GB | qwen3.5:9b |
| 12 GB / 16 GB | qwen3.5:9b-q8_0 |
| 24 GB | qwen3.8:27b |
| 32 GB or more | qwen3.5:35b-a3b |

It works with **NVIDIA** (CUDA), **AMD** and **Intel** (Vulkan) cards, on Windows and Linux. With none of those it runs on the CPU, which is slower. On Linux, NVIDIA cards need the NVIDIA driver installed. Bigger models understand more but download more: from about 1 GB to about 22 GB.

**What may it do?**

| Choice | Meaning |
|---|---|
| **Look only (it can read, never change)** | Safe for questions. |
| **Ask me first (it asks before every change)** | **Recommended.** Every change shows a Yes/No box. |
| **Do it (changes without asking, except on LIVE)** | Faster, but only for test servers. On a server marked **Players on it? Yes**, it always asks anyway. |

**More options:** **Other model** to type a model name yourself, and **Also use built-in graphics** for laptops without a separate graphics card.

**Save settings** saves your choices; if you changed the size, it also downloads the new model. **Set up the AI helper** downloads the AI program (Ollama, about 1.6 GB, once) and the model, into `C:\Users\<you>\.dayz_panel\ollama` (Linux: `~/.dayz_panel/ollama`). Nothing is installed system-wide.

**Safety:** the AI **cannot delete files** and **never sees your passwords**.

---

## 12. Tab 7: Help

![Help tab](docs/images/07_help.png)

- **Setup guide** has the **Open the setup guide** button.
- **Help: running a DayZ server with this panel** has a short version of this manual: the words you'll see, making a new server, everyday jobs, and what to do when something goes wrong.

---

## 13. Advanced tabs 8 to 13

Tick **Advanced tools** at the top to see these.

### Tab 8: Shop *(needs DayZ Expansion Market)*

![Shop tab](docs/images/08_shop.png)

Edit the trader shops: what each trader sells and for how much.

1. Press **Load shop from server**.
2. Pick a **Trader**. **Add section** adds a category (for example "Rifles").
3. In **Items**, change prices and stock, or press **Add item** (use the exact item class name, for example `M4A1`).
4. Press **Review & save**: it lists the changes, then saves with a backup. **Discard** throws your unsaved changes away. Changes show after a **restart**, and players must close DayZ completely and rejoin.

### Tab 9: Map & placement *(trader positions need DayZ Expansion Market)*

![Map & placement tab](docs/images/09_map_placement.png)

Place traders, ATMs and objects on the map.

**Add a fire barrel or other object next to a trader:** **Load**, then choose **Place it** (**Next to a trader**, **Where a player last stood** or **A position I type in**), the **Trader**, the **Object** (coloured fire barrels, or **Other** with its class name), and **Sideways (m)**, **Forward (m)** and **Turn (deg)**. Press **Add**, then **Save changes**. You can tick **Restart the server after saving** and **Make a backup first**. Objects are saved in `PanelObjects.map` and appear after a restart.

**The map:** **Load traders from server** shows them as pins. Click the map to choose a spot, click a pin to edit it, scroll to zoom and drag to move. **Use the built-in Nasdara map** or **Load my own picture** (a square picture of the whole map), with **Picture strength**, **Flip picture upside down**, **Fade the picture as you zoom in**, **Also show the panel's town names**, **Remove picture** and **Show buildings**.

**Placed traders:** select one to edit it.
- Position: **Type (class)**, **Trader file name**, **X (east)**, **Height**, **Z (north)**, **Facing (deg)**.
- Nudge it: **Up**, **Down**, **West**, **East**, **North**, **South**, **Turn +15**, **Turn -15**.
- **Use a player's last position:** stand on the spot in game, then press this. It's the best fix for traders that float or sink.
- **Dress this trader:** **Name shown above the trader**, then gear with **Add**. **Copy outfit** takes the gear from another trader.
- **Add as new**, **Update selected**, **Delete selected**. **Pending changes** lists what will be saved.

### Tab 10: History & undo

![History tab](docs/images/10_history.png)

**Load history** lists every save made from this program, with the date and the files it changed. **Undo this save** puts those files back and restarts the server (it asks first). Use it when a change made things worse.

### Tab 11: Command window

![Command window tab](docs/images/11_command_window.png)

A command line on the server picked in **Working on**, the same as typing in its own console window. **For experienced users.**

- Type a command and press **Enter** (or **Enter (send the command)**). **Shift+Enter** adds a new line, and the **Up/Down** keys bring back earlier commands. It remembers the folder after `cd`.
- **Quick** buttons: **Server status**, **Disk space**, **Memory**, **Busiest programs**, **List folder**, **Service log**, **Listening ports**.
- **Give up after** 30 seconds to 15 minutes.
- Programs that need a keyboard (`nano`, `top`, `vim`) won't work; `top -bn1` does.
- **Copy all** and **Clear**.

> **Careful:** it runs exactly what you type, with no undo. Be very careful with `rm` and `del`.

### Tab 12: Give items *(money needs DayZ Expansion Market)*

![Give items tab](docs/images/12_give_items.png)

Put cash or any item straight into an online player's inventory.

1. **Install the helper** adds a small script to the mission's `init.c`, with a backup. It restarts the server once. **Remove the helper** takes it out again; **Check for script errors** checks it.
2. **Refresh**, then pick a **Player (online now)**.
3. **Money:** the **Currency item**, **Value of one note** and **Amount of money** (it shows how many notes that is). **Any item:** the **Item class name** and **How many**.
4. Press **Send to player**.

### Tab 13: Remote access *(Linux servers)*

![Remote access tab](docs/images/13_remote_access.png)

Puts a copy of the program **on the server itself** with a private web address, so you can manage it from **any browser, anywhere**: a laptop, or your phone. You log in with a password **plus a 6-digit code** from an authenticator app on your phone. **Nothing is opened on your router.** Do the steps in order; if you have a test server, try it there first.

1. **Check** shows how far along this server is.
2. **Step 1. Put the panel on the server:**
   - **Choose a password (10+ characters)** and **This server is** (test or live).
   - **Also allow the Command window over the internet (more risk)** is optional.
   - Press **Install**. It then shows a setup key: add it to an authenticator app on your phone (Google Authenticator, Authy or Microsoft Authenticator) to get the 6-digit login codes.
3. **Updating the remote copy:** after you get a new version of this program, press **Update the remote panel on this server**.
4. **Step 2. Get a free private web address (Tailscale):**
   - First make a free account at **tailscale.com**. In its admin page, open **DNS** and turn on **MagicDNS** and **HTTPS certificates**.
   - Then press **2a. Install Tailscale on the server**, **2b. Sign the server in** (open the link it shows) and **2c. Turn on the public address**.
   - **Turn the public address off** switches it off again.
5. **Phone app (Android):** **Turn on the private https address**, which only your own Tailscale devices can reach. Then:
   - Install the **Tailscale** app on the phone and sign in with the same account.
   - Open the `https://....ts.net` address in Chrome on the phone and log in.
   - In the Chrome menu (**⋮**), choose **Install app**.
6. **Remove remote access from this server** removes everything again.

---

## 14. Where your server can run

### A. On this PC (Windows)

The easiest choice. Pick **This PC** in **Working on**. No login needed.

- This PC must stay on while people play.
- Playing DayZ and hosting on the same PC works, but needs plenty of memory: 16 GB minimum, and 32 GB is comfortable.
- **Start with Windows: on** (Advanced, in the profile) starts the server when Windows starts.

### B. On another Windows PC in your home

Good for an old PC that stays on.

**On the server PC (once):**
1. Make sure the Windows user has a **password** (a PIN alone won't work): **Settings → Accounts → Sign-in options → Password**.
2. Make sure the network is **Private**: **Settings → Network & internet →** your connection **→ Private network**.
3. Install DayZ Server Admin, then go to **Home → Set up this PC as a server PC → Turn on**, and say **Yes** to Windows.
4. Write down the **address** and **user name** it shows.

**On your gaming PC:**
1. **Home → Server profiles → Add a Windows server PC**, or **Working on → + Add a Windows server PC on my network...**.
2. Type the address, user, password and server folder.
3. Pick it in **Working on**, type the password, and press **Connect**.

### C. On this Linux PC

If DayZ Server Admin itself runs on Linux, **This PC** means this Linux computer. No SSH or login is needed.

1. Pick **This PC** in **Working on** (or choose **On this PC (Linux)** in the setup guide).
2. Press **Connect**. It asks for **your Linux password**. That's only for the admin steps (sudo): adding the server's system service and opening the firewall. It's never saved, and you can leave it empty if you only want to look around.
3. Build the server in **3. New server**. It goes in a folder in your home folder (default `dayzserver`) and runs as your own user, with a service that starts it when the computer starts.

This also works on a Linux **server box** with a desktop: run DayZ Server Admin there and manage its own server as "This PC". To manage it from another PC instead, use **Set up this PC as a server PC → Turn on** on the Linux computer. It installs and switches on the OpenSSH server and, if a firewall is on, allows your home network only. Your system asks for your password in a small window; if it can't show one, the panel shows a line to paste into a terminal.

### D. On a Linux computer or virtual machine (VM)

Best for a server that runs all the time.

**Making a Linux VM:**
1. **Where it runs:**
   - **Hyper-V** is built into Windows Pro: turn it on in **Windows Features**.
   - **VirtualBox** is free and works on any Windows.
   - A NAS can run one too: **TrueNAS** (Virtualization page), **Proxmox**, Unraid and others.
   - A spare PC works as well: install Linux on it directly.
2. **Download Ubuntu Server 24.04 LTS** from ubuntu.com/download/server. It's free.
3. **Create the VM:**
   - At least **4 CPU cores**, **12 GB memory** (16 GB for modded maps) and **60 GB disk**.
   - Set the network to **bridged** (VirtualBox: **Bridged Adapter**; Hyper-V: an **External** switch), so the VM gets its own address on your home network.
4. **Install Ubuntu:** keep the defaults, create a **user and password**, and tick **Install OpenSSH server** when it asks.
5. **Find its address:** after the restart, log in on the VM's screen and type `ip -4 addr`. Use the address that starts with `192.168.` or `10.`.
6. **Fix the address:** in your router, give that address to the VM for good. This is called a **DHCP reservation** or **static lease**.

**Connect from the program:**
1. In **Working on**, choose **+ Add a server...**: **System: Linux**, Address, User, **Login: Password**.
2. **Save profiles**, then pick it, type the password, and press **Connect**.
3. If a DayZ server is already on it, the program finds it.

**Several servers on one computer:** that's fine. Give each its own **Game port** (2302, 2402, 2502...) and its own folder and service name. **3. New server** does this when you pick **New Linux server...**.

---

## 15. Letting friends join: ports and addresses

At home, you can always join your own server. **Friends outside your home** reach it through your **router**, so the router has to be told to pass the game's traffic to the server computer. This is called **port forwarding**.

### Which ports

For a server on game port **2302** (the default):

| Protocol | Port(s) | What for |
|---|---|---|
| **UDP** | **2302 – 2305** | The game itself (game port to game port + 3) |
| **UDP** | **27016** | The Steam query port, so the server shows in the server list |

For another game port, add the same amounts: for **2402**, forward UDP **2402–2405** and **27116**. **3. New server** and **Setup guide step 5** show your exact numbers.

### How to forward them

1. **Find your router's page.** The address is usually printed on the router, often `192.168.0.1`, `192.168.1.1` or `10.0.0.1`. Open it in a browser and log in with the router's admin password.
2. **Find Port forwarding.** It may also be called *Virtual server*, *NAT*, *Port mapping* or *Gaming*, and is often under **Advanced** or **Firewall**.
3. **Add a rule for each line above:** protocol **UDP**, the port or range, and the **server computer's address** (for example `192.168.1.60`). Save.
4. **Give the server computer a fixed address** (DHCP reservation / static lease) on the same router. Otherwise the forward breaks when its address changes.

The **firewall on the server computer** is opened by **New server** already.

### Your internet address

Friends need your **internet (public) address**. **Setup guide step 5** shows it, or visit whatismyip.com from any PC in your home. Home addresses can change now and then; if friends suddenly can't connect, check it again.

### When port forwarding can't work (CGNAT)

Some internet providers share one public address between many customers. Look at your router's **WAN / internet address**. If it starts with **100.64** to **100.127**, or doesn't match whatismyip.com, port forwarding **won't work**. Your options:

- Ask your provider for a **public IP** (often free or cheap).
- Use a VPN everyone joins, such as **Tailscale**, and play over it.

---

## 16. Finding your server in DayZ

1. **Start the server** (**Home → Start**). The first build starts it for you.
2. Open **DayZ** from Steam. In the launcher, go to **Servers**.

| Who | How |
|---|---|
| **You, at home** | The **LAN** tab lists it. Or press **Direct Connect**, type the server computer's **local address** (for example `192.168.1.60`) and port **2302**, tick **Add to Favorites**, then **Connect**. |
| **Friends** | **Direct Connect** with **your internet address** and port **2302**, tick **Add to Favorites**. Or search the **Community** tab for your server name; it can take **10 to 30 minutes** after starting to show up there. |

**Modded maps** (Namalsk, Deer Isle, Badlands and others): the launcher offers to download the mods the server needs. Say **yes**, or subscribe to them on the Steam Workshop first. The build lists them.

**Can't see it?**
- Check that **Home → Status** says the server is running.
- Check the ports (section 15).
- Check the launcher's filters: version, "Show full", map, and so on.
- Look in **5. Logs & health** for errors.
- Ask the AI helper.

---

## 17. Everyday jobs, step by step

**Restart after changing settings:** **Home → Restart**.

**Update the game and mods after a DayZ patch:**
1. **2. Mods & updates → Check** (Linux: **Check now**).
2. Press **Update everything that needs it** (Linux: tick the items and press **Update selected**; sign in to Steam if asked).
3. The server restarts by itself.

**Add a Workshop mod:**
1. **2. Mods & updates → Install mod**: paste the Workshop link.
2. Check its place in the **Load order**, then **Save load order** with **restart if running**.
3. Tell players to subscribe, or let the launcher download it.

**Change the server name, password or player count:**
1. **4. Settings → Where: Server folder → File: serverDZ.cfg → Open**.
2. Change `hostname`, `password` or `maxPlayers`.
3. **Save**, then **Restart**.

**Change starting gear:** **4. Settings → What new characters start with**, then **Save** and **Restart**.

**Undo a change:** **Advanced tools → 10. History & undo → Load history**, then **Undo this save** on the change.

**Back up before something risky:** **Home → Make a backup**.

**Add a second map on the same computer:** **3. New server → Server: New Linux server...** (or a new Windows profile), with its own **Game port**, for example 2402. Forward that server's ports too.

**Free up disk space:** **5. Logs & health → Disk space and crash files → Check**, then **Clean up**.

**Delete a server you no longer want:** **Home → Server profiles →** open it, then **Delete server and its files**. Your other servers aren't touched.

**Try something safely:** tick **Practice mode** at the top, do it, read what *would* happen, then untick and do it for real.

---

## 18. Troubleshooting

| Problem | What to do |
|---|---|
| **"Windows protected your PC"** when installing | Normal for a new program that isn't signed. Click **More info → Run anyway**. |
| **Steam says the password is wrong or asks for a code** | Type the newest **Steam Guard code** and press **Sign in** right away. After many tries Steam locks the account for **about an hour**; wait, then try once. |
| **"Steam: Cached credentials not found"** | The server forgot its Steam login. Sign in again in the Steam row at the top. |
| **"Connection timed out"** when connecting | The server computer is off, asleep or at a different address. Turn it on, check the address (`ip -4 addr` on Linux, `ipconfig` on Windows), and check the cable or Wi-Fi. |
| **"Permission denied"** or the login fails | Wrong user or password. On Windows server PCs, use the Windows **password**, not the PIN. |
| **Another Windows PC won't connect** | On that PC: press **Turn on** under **Set up this PC as a server PC**, make sure the network is **Private**, and check the user has a password. |
| **Server won't start after an update** | **2. Mods & updates → Check**, and update the **DayZ server** too. Mods are often newer than an old server. Then look in **5. Logs & health** for script errors. |
| **Script errors in the log** | Usually a mod that's outdated or loads in the wrong order. Update mods and check that frameworks (CF, Dabs) load first. |
| **Players kicked for a mod / signature** | The player and server have different versions of a mod. Update the mod on the server and restart; the player restarts DayZ so Steam updates theirs. |
| **Server not in the Community list** | Wait 10 to 30 minutes after starting. Check the **query port** (27016 for game port 2302) is forwarded. Use **Direct Connect** meanwhile. |
| **Friends can't join, but you can** | Port forwarding, the server computer's fixed address, or CGNAT. See [section 15](#15-letting-friends-join-ports-and-addresses). |
| **Disk full on a Linux server** | **5. Logs & health → Disk space and crash files → Clean up**. |
| **Trader changes don't show** | Restart the server; players must **close DayZ completely** and rejoin. |
| **The AI helper is slow** | Pick a smaller size in **How much graphics memory may it use?**, or press **Turn off** and use a ChatGPT or Claude account instead. |
| **The AI keeps repeating itself** | Press **New chat** and ask again, more specifically. |
| **The window closed and the panel stopped** | Closing the black window stops the program. Start it again from the Start menu. Your servers keep running. |
| **Anything else** | Ask the AI helper *"What is wrong with my server?"*. It reads the status and log for you. |

---

## 19. Questions people ask

**Does closing the program stop my server?**
No. The DayZ server keeps running. The program is only the remote control.

**Are my passwords saved?**
No. Server, Windows and Steam passwords are only used for that action. Only AI API keys and the ChatGPT sign-in are kept, on your PC, in `.dayz_panel`.

**Can I run more than one server?**
Yes, on one computer or several. Give each one its own **Game port** and folder.

**Does it work with any map?**
The built-in list covers Chernarus, Livonia, Sakhal, Badlands, Namalsk, Banov and Deer Isle. **Other map (type it in)** works for other Workshop maps if you know the mission name.

**Do players need to install anything?**
Only the mods your server uses. The DayZ launcher offers to download them.

**Is the AI helper required?**
No. Everything works without it. It's an optional helper.

**What does it cost?**
The program is free. The local AI is free. ChatGPT needs a paid plan, and Claude or OpenAI keys are paid per use.

**What's Practice mode for?**
Learning. Every button shows what it would do and changes nothing.

---

## 20. Words you will see

| Word | Meaning |
|---|---|
| **Server profile** | A saved entry for a server: where it lives and how to log in. |
| **Working on** | The server all tabs act on. |
| **steamcmd** | Valve's tool that downloads the DayZ server and Workshop mods. |
| **Workshop / mod** | Add-ons from the Steam Workshop. **-mod** = players need it too. **-servermod** = server only; players must not have it. |
| **Load order** | The order mods load in. Frameworks go first. |
| **Mission** | The map's world files: loot, spawns, traders. For example `dayzOffline.chernarusplus`. |
| **serverDZ.cfg** | The server's main settings file. |
| **init.c** | The mission's start-up script. |
| **RPT / ADM log** | Server log (errors and mods) and admin log (players, kills, chat). |
| **Port** | A numbered "door" on a computer. DayZ uses UDP 2302–2305 and a query port. |
| **Port forwarding** | A router rule that sends traffic from the internet to one computer at home. |
| **Local address / IP** | A computer's address inside your home (`192.168.x.x` or `10.x.x.x`). |
| **Public address / IP** | Your home's address on the internet. Friends use it. |
| **DHCP reservation** | A router setting that gives a computer the same local address every time. |
| **CGNAT** | When your provider shares one public address between customers, so port forwarding can't work. |
| **VM (virtual machine)** | A computer running inside another computer or NAS. |
| **SSH / OpenSSH** | A secure way to log in to another computer. The program uses it to manage other PCs and Linux servers. |
| **Key file** | A login file that replaces a password for SSH. |
| **sudo** | "Run as administrator" on Linux. |
| **Service** | On Linux, a program that runs in the background and can start with the computer. |
| **RCon** | Remote control port used to shut a Windows server down cleanly. |
| **Expansion** | A popular set of DayZ mods (Market, Core and more). Some tabs need it. |
| **Practice mode** | Shows what would happen, and changes nothing. |
| **VRAM** | Graphics card memory. It decides which local AI size fits. |
| **Ollama** | The free program that runs the local AI on your PC. |
| **Tailscale** | A free private network service used for remote access. |

---

*Something unclear or missing in this manual? Open an issue on the project's GitHub page.*
