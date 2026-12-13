# Evidence: dashboard-getting-started

Topic: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/dashboard/getting-started.adoc`

Read on 2026-12-13 from `ike-dashboard` on `main` at HEAD `7ce3d00`. Line numbers are those of the
committed files. The working tree of `ike-dashboard` has one uncommitted change (to `DashboardApp.java`,
`ike-dashboard-app/pom.xml` and a test): it moves to `ike-desktop` 4 and drops Help's *Getting started*.
In the working-tree copy of `DashboardApp.java`, every line cited below from line 186 on is two lines
earlier. The dashboard's committed `pom.xml` (line 29) uses `ike-desktop` 3, so the menu library is cited at
its tag `v3` (`git show v3:<path>` in `ike-desktop`); the Window menu, About box and macOS app-menu lines are
the same at `v3` and on `ike-desktop` main.

## Checked

1. The Dashboard keeps Komet versions side by side, keeps the knowledge bases in `~/Solor` current, and
   opens any knowledge base in any installed Komet: `ike-dashboard/README.md:3-5`;
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:60-63`;
   a newer Komet "installs next to the Komets you have": `.../app/Notices.java:240-244`.
2. Each Komet it opens runs as an independent process: `.../app/KometLauncher.java:29`, `:357`. Quitting
   the Dashboard stops only a service started from the Service view, never a Komet:
   `.../app/DashboardApp.java:424-441`. The update card says Komets that are running keep running:
   `.../app/Notices.java:268`.
3. `~/Solor` is how the screen names the folder: `.../app/KnowledgeBase.java:146-150`.
4. The download page is `https://ike.network/dashboard`, with a Mac (Apple silicon) and a Windows (64-bit)
   installer, each link fetching the newest version: `ike-network-site/src/site/asciidoc/dashboard.adoc:3-4`,
   `:15-19`; `ike-dashboard/README.md:13-23`.
5. Mac installer `IKE-Dashboard-osx-aarch64.pkg`, a `.pkg` named *IKE Dashboard*:
   `ike-dashboard/ike-dashboard-app/src/main/jpackage/installer-mac.args:1-6`;
   `ike-network-site/src/site/asciidoc/dashboard.adoc:3`, `:25-28`.
6. It installs into `/Applications` and hands the application to the person who installed it, so the
   Dashboard can update itself in place: `ike-dashboard/ike-dashboard-app/src/main/jpackage-resources/mac/postinstall:2-10`;
   in place only where it can write: `.../app/SelfUpdate.java:316-318`.
7. The `.pkg` is signed and notarized: `ike-dashboard/ike-dashboard-app/pom.xml:275-283` (sign.args on the
   installer), `:302-310` (`notarize-installer`); `ike-dashboard/ike-dashboard-app/src/main/jpackage/sign.args:1-2`.
8. Windows installer `IKE-Dashboard-windows-x86_64.msi`, per user (no administrator password), in the
   Start menu under *IKE Network*, with a desktop shortcut:
   `ike-dashboard/ike-dashboard-app/src/main/jpackage/installer-windows.args:1-9` (`--win-per-user-install`,
   `--win-menu`, `--win-menu-group "IKE Network"`, `--win-shortcut`).
9. The Windows installer is not signed: `installer-windows.args` has no signing argument, and `sign.args`
   (`--mac-sign`) is used only by the macOS `signed-app` profile: `ike-dashboard/ike-dashboard-app/pom.xml:271`, `:280`;
   `ike-dashboard/README.md:18-20`; `.../app/SelfUpdate.java:57-58`.
10. The window opens on *Notices*: `.../app/DashboardView.java:255`, `:331`, `:436`.
11. One card per finding, the most urgent first: `.../app/Notices.java:126-150`; card colours by urgency:
    `.../app/DashboardView.java:2127-2131`.
12. Each card has its action's button and a *Dismiss* link: `.../app/DashboardView.java:2153-2180`, `:2191-2200`.
13. With no cards: _Nothing needs your attention._, or _No knowledge bases downloaded. Get one from Nexus to
    begin._ when there is no knowledge base: `.../app/DashboardView.java:1443-1446`.
14. Checks run when the Dashboard starts and every hour: `.../app/DashboardApp.java:78`, `:312`, `:315-316`;
    a refresh reads the knowledge bases and installed Komets, then Nexus: `:492-551`.
15. *↻* at the top right of every view, with the tooltip about knowledge bases, Komets and Nexus:
    `.../app/DashboardView.java:146`, `:352-359`.
16. One switch with five views, left to right *Knowledge Bases*, *Projects*, *Komet*, *Service*, *Notices*:
    `.../app/DashboardView.java:166`, `:222-226`, `:315-349`.
17. Knowledge Bases: a list with *Search* and *Name* / *Recent*, the chosen one's detail beside it:
    `.../app/DashboardView.java:143-145`, `:275-299`, `:417-431`.
18. *Get from Nexus…* under the list opens the *Knowledge bases on Nexus* window:
    `.../app/DashboardView.java:151`, `:362`, `:374-375`, `:2874-2879`.
19. Projects: the projects that build knowledge bases, kept apart from the knowledge bases:
    `.../app/DashboardView.java:106`, `:164-166`.
20. Komet: the Komets running, under *Running*, above the Komets installed:
    `.../app/DashboardView.java:234-242`, `:1459-1470`, `:1696-1701`.
21. The Komet switch reads `Komet  ·  new` when a newer Komet is available: `.../app/DashboardView.java:811-822`;
    found on Nexus first, else GitHub: `.../app/KometReleases.java:43-46`.
22. Service runs a tinkar-service build on a knowledge base on this computer, for local development:
    `.../app/ServicePane.java:415-421`; `.../app/DashboardView.java:225-226`.
23. The Notices switch counts notices and those at risk (`Notices  ·  3  (1 at risk)`):
    `.../app/DashboardView.java:1422-1425`.
24. The status line at the foot of the window, such as `… · all up to date`:
    `.../app/DashboardApp.java:691-694`; footer layout: `.../app/DashboardView.java:438-453`.
25. *Show last log* opens the log of the Komet last started: `.../app/DashboardView.java:172`, `:440-446`, `:2758-2765`.
26. Each download, upgrade, reinstall or install under way has a row with a bar and *Cancel* above the footer:
    `.../app/DashboardApp.java:91`; `.../app/DashboardView.java:2518-2580`.
27. The menus *File*, *Edit*, *Window*, *Help*, every IKE desktop application's, at the top of the window:
    `.../app/DashboardApp.java:188-201`, `:300`; `ike-desktop/src/main/java/network/ike/desktop/StandardMenus.java:43-62`,
    `:176-194` (tag v3).
28. On macOS they are in the screen's menu bar, and About and Quit go into the app menu named after the
    application, *About IKE Dashboard* and *Quit IKE Dashboard*: `ike-desktop/.../StandardMenus.java:58-61`,
    `:187-189` (tag v3); `ike-desktop/src/main/java/network/ike/desktop/MacAppMenu.java:219`, `:237` (tag v3);
    the application's name: `.../app/DashboardApp.java:183`.
29. Elsewhere *Quit* is in *File* and *About IKE Dashboard* in *Help*: `ike-desktop/.../StandardMenus.java:58-61`,
    `:227-231`, `:238-243` (tag v3).
30. *File* has *Close Window*: `ike-desktop/.../StandardMenus.java:200-212` (tag v3).
31. *Edit* has *Undo*, *Redo*, *Cut*, *Copy*, *Paste*, *Select All*, on the focused text field:
    `ike-desktop/.../StandardMenus.java:330-358`, `:381-387` (tag v3).
32. *Window* has *Minimize*, *Zoom*, *Move & Resize* and other placing commands:
    `ike-desktop/src/main/java/network/ike/desktop/WindowMenu.java:44-47`, `:195-238` (tag v3).
33. *About IKE Dashboard* shows the version and when it was built:
    `ike-desktop/src/main/java/network/ike/desktop/AboutBox.java:71`, `:116-121` (tag v3);
    `.../app/DashboardApp.java:174-186`.
34. No *Settings…*: the Dashboard's `DesktopApp` has no settings action, and *Settings…* is added only for one:
    `.../app/DashboardApp.java:182-186`; `ike-desktop/src/main/java/network/ike/desktop/DesktopApp.java:82-85`,
    `ike-desktop/.../StandardMenus.java:214-220` (tag v3).
35. *Developer options*, a check box under the list of installed Komets, kept by the Dashboard:
    `.../app/DashboardView.java:213`, `:1716-1734`; `.../app/DashboardApp.java:235-239`.
36. With it on, the Open rows offer *with the UI driver*, which starts Komet with its UI driver on a port
    only programs on this computer can reach: `.../app/DashboardView.java:667-680`, `:1848`, `:3177`.
37. The Name / Recent order is kept: `.../app/DashboardApp.java:243-244`.
38. The Komet a knowledge base opens in is kept: `.../app/DashboardView.java:3161-3168`;
    `.../app/KometPins.java:49`.
39. Only the installed application updates itself; it asks Nexus when it starts and at each hourly refresh:
    `.../app/SelfUpdate.java:238-260`; `.../app/DashboardApp.java:302-303`, `:623`, `:682-690`.
40. The card _IKE Dashboard <version> is available_ with *Update and restart*:
    `.../app/Notices.java:259-269`; `.../app/NoticeAction.java:106-111`.
41. The new version downloads as a transfer row that can be cancelled; a cancelled download continues next
    time: `.../app/DashboardApp.java:1129-1162` (`:1155`).
42. It checks the download, waits for the other transfers and changes to finish, then quits and restarts as
    the new version: `.../app/DashboardApp.java:1140-1153`, `:1199-1210`; `.../app/SelfUpdate.java:418-455`.
43. The previous version is kept until the new one has started: `.../app/Notices.java:262-264`;
    `.../app/SelfUpdate.java:46-48`, `:208-215`.
44. Where the Dashboard's folder cannot be changed, the new version goes in another folder, which the card
    names: `.../app/Notices.java:265-267`; `.../app/SelfUpdate.java:308-321`.
45. A Mac Dashboard opened from where it was downloaded runs translocated and cannot update itself; the card
    _Move the IKE Dashboard into your Applications folder_ with *Move and restart* moves it into
    `~/Applications` and restarts it: `.../app/Notices.java:250-257`; `.../app/NoticeAction.java:113-119`;
    `.../app/SelfUpdate.java:186-187`, `:232-235`, `:311-315`; `.../app/DashboardApp.java:1168-1193`.

(`.../app/` is `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/`;
`ike-desktop/.../` is `ike-desktop/src/main/java/network/ike/desktop/`.)

## Left out

- **Help's first item.** On committed main (`ike-desktop` 3) Help has *Getting started*, which opens the IKE
  Network's site (`DashboardApp.java:171-183`; `StandardMenus.java:234-245`, tag v3). The uncommitted change in
  the working tree moves to `ike-desktop` 4, which drops *Getting started* for the Dashboard and adds *About the
  IKE Network*. The topic names only *About IKE Dashboard* in Help until that change lands or is dropped.
- The rest of the Window menu (*Close*, *Fill*, *Center*, *Bring All to Front*, *Cycle Through Windows*, the
  list of windows) and the keyboard shortcuts: summarised as "other commands that size and place the window".
- The macOS fallback when the app menu cannot be reached (About in Help, Quit in File, and a logged warning),
  which depends on launcher flags (`README.md:513-519`): internal.
- A Linux application and Linux menus (`README.md:513-519`, `:533-535`): the download page offers no Linux
  installer.
- The update's checksum and signature checks (`.sha1`, `codesign`, `spctl`; `SelfUpdate.java:37-44`,
  `:440`, `:504-517`): true, cut for length.
- Self-update internals: `ditto`, `.ike-dashboard-update`, the swap helpers, `self-update.log`,
  `%LOCALAPPDATA%` paths (`README.md:540-581`): internal.
- A Dashboard run from a build offers no update; `DashboardCommand self-update` (`README.md:583-585`):
  for developers, and the command-line topic's.
- Moving a translocated Dashboard opens one already in `~/Applications` that is as new
  (`DashboardApp.java:1178-1184`): edge case.
- The Dashboard's own log (`README.md:269-283`): another topic's (command line) or not needed to start.
- Settings that are kept as preferences but have no control in the window: the knowledge-base folder, Komet
  install location, repository URL, server id, local repository, log folder, projects folder
  (`DashboardSettings.java:102-121`): no user meets them.
- *Collections* in the Nexus window, heap per knowledge base, who Komet opens as, the authors file, trial
  copies, *Install from a folder…*, the Running list and *Quit…*, the Not managed section, the New
  knowledge base form: other topics'.
- The README's "The window has three views" (`README.md:60-65`): out of date; the code has five.
- The release process (TeamCity *Publish to GitHub*, MSI version numbers): internal.
- Design (`ike-lab-documents/.../dev/ike-dashboard.adoc`): Sparkle (decision 2, not chosen), the three card
  views and the holder record (`:441-496`, decision 8), the landing summary, journal tiles and request inbox
  (decision 15): plans or not built in this form.

## Not checked

- The SmartScreen words _Windows protected your PC_, *More info* and *Run anyway* are Windows' own, not the
  Dashboard's. The source is the download page (`ike-network-site/src/site/asciidoc/dashboard.adoc:40-41`) and
  the README (`README.md:18-20`); the code confirms only that the `.msi` is unsigned (Checked 9).
- "macOS opens it without a warning" is the consequence of signing and notarization (Checked 7), as the
  download page says (`dashboard.adoc:30-31`); macOS's behaviour itself is not in the code.

## Figures

### dashboard-getting-started-first-screen

- **Set up:** the installed Dashboard, started fresh, with only non-licensed knowledge bases in `~/Solor`
  (for example _ike-starter-set_ and _pizza-kb_). Before taking it, make sure no card names a licensed
  knowledge base: the collection card and _New on Nexus_ cards list knowledge bases on Nexus by name, so
  clear the licensed ones from *Collections* in the Nexus window or *Dismiss* those cards. Leave *Notices*
  chosen.
- **Take:** the whole window, with the view switch (the toggle buttons *Knowledge Bases*, *Projects*,
  *Komet*, *Service*, *Notices*), the *↻* button at the right, two or three cards, and the line
  _Nexus checked …_ under them.
- **Caption:** The Notices screen, the first screen of the IKE Dashboard.
- **Alt text:** The IKE Dashboard window. Across the top, a switch with Knowledge Bases, Projects, Komet,
  Service and Notices, Notices chosen, and a Refresh button at the right. Below, the heading Notices and
  coloured cards, each with a title, a line of detail, an action button and a Dismiss link.

### dashboard-getting-started-developer-options

- **Set up:** the *Komet* view, with one installed Komet chosen in the list and *Developer options*
  (id `developer-options`) ticked, so the chosen Komet's Open row shows *with the UI driver*
  (id `open-with-driver`). Choose a non-licensed knowledge base, such as _pizza-kb_, in that Open row.
- **Take:** the Komet view below the *Running* section: the list of installed Komets with the bar under it
  (*Install from a folder…*, id `komet-install-folder`, and *Developer options*), and the chosen Komet's
  detail with its Open row.
- **Caption:** Developer options, under the list of installed Komets, adds with the UI driver to the Open rows.
- **Alt text:** The Komet view: a list of installed Komet versions, with an Install from a folder button and
  a ticked Developer options check box beneath it, and beside it the chosen Komet's detail, whose Open row
  ends with a with the UI driver check box.

### dashboard-getting-started-update-card

- **Set up:** an installed Dashboard older than the newest `ike-dashboard-app` on Nexus, run from a folder
  it can write (the Applications folder after the installer), so its Notices shows
  _IKE Dashboard <version> is available_. Do not click the button.
- **Take:** that one card, with its title, its detail (_You have … The new version replaces this one and
  the dashboard restarts. …_), its _checked …_ line, and its *Update and restart* button and *Dismiss*.
- **Caption:** The card that offers a newer version of the Dashboard.
- **Alt text:** A Notices card titled IKE Dashboard and a version number, is available, saying which version
  you have and that the new one replaces it and restarts the Dashboard, with an Update and restart button
  and a Dismiss link.
