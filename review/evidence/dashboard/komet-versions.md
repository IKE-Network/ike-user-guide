# Evidence: dashboard-komet-versions (Komet versions on this computer)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/dashboard/komet-versions.adoc`

Code read on `ike-dashboard` `main` at `7ce3d00` (2026-12-12). Every path below is relative to `~/ike-dev`.
Prose: 867 words (headings, header and comments not counted).

## Checked

1. The view is the switch button *Komet*, between *Projects* and *Service*; its pane puts the Running list above the installed Komets' list and detail.
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:224`, `:349`, `:1459-1488`, `:2955-2958`
2. The Komets installed are found in the Applications folders and the dashboard's install location, and listed newest version first.
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometInstallations.java:77-90`, `:124-126`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1697-1701`, `:1751`
3. The marks beside a version: _newest_, _built on this computer_, _set for some_ (a knowledge base is set to it), _running_.
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1995-2012`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometInstallation.java:40`
4. Knowledge bases open in the newest Komet from a release unless they are set to another.
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/LauncherChoice.java:87-112`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometInstallations.java:224-233`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1799-1800`
5. The detail says where the Komet is (_Application … in …_) and what it is used for.
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1797-1805`
6. *Open* in the detail opens a knowledge base once in this Komet without changing which Komet it is set to.
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1810-1856`
7. *Show in Finder* shows the Komet in the Finder.
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1859-1860`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/Finder.java:66-72`
8. *Knowledge bases* lists _Set to open in it_ and _Only it can open_.
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1871-1896`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometRemoval.java:55-62`
9. *What changed* shows the version's release notes, each change linked.
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1900-1950`
10. On Windows the window says File Explorer and Recycle Bin.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/Finder.java:53-64`
11. A newer Komet is looked for at start, every hour, and on *↻* (Refresh).
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:78`, `:243`, `:310-314`, `:490-560`, `:662-664`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:146`, `:354`
12. With a newer Komet the switch reads _Komet · new_ (the code has two spaces each side of the dot).
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:811-822`
13. The band above the list says _Komet <version> is available_ with *Install*; Notices offers *Install Komet <version>*.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1752-1763`, `:2379`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/Notices.java:237-245`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NoticeAction.java:94-98`
14. A row above the footer shows the download, with *Cancel*.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:1071-1075`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:453`, `:2522-2527`
15. The footer says _Installed Komet <version> in <folder>_.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:1084-1088`
16. A new Komet comes from Nexus, or from GitHub when Nexus has none, and is checked against its source's checksum (none published: not installed).
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometReleases.java:80-92`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometInstaller.java:151`, `:193`, `:398-424`
17. The Komets you have stay installed beside it: a new folder, never over one.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometInstaller.java:48-56`, `:131-132`, `:441-445`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/Notices.java:243`
18. *Install from a folder…* is below the list and opens a folder chooser.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:765-771`, `:1718-1734`
19. The folder may be the Komet itself (`bin/launchKomet` and `bin/java`) or the working set that built it.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometInstaller.java:68-69`, `:282-342`
20. It is copied beside the other Komets as `komet-<version>`.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometInstaller.java:250-274`, `:386-388`
21. Its version is the one the folder records, else the time it was built (the window gives none of its own).
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometInstaller.java:234-245`, `:351-377`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:1108`
22. A later build in that folder does not change the copy.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometInstaller.java:213-219`, `:259-264`
23. A refused folder is reported in the footer and nothing is copied (refusals come before the copy; the staging folder is removed on failure).
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:1115-1117`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometInstaller.java:234-257`, `:275-277`, `:292-328`
24. Such a Komet is marked _built on this computer_, is never the newest, and a knowledge base opens in it only when set to it or when opened from its detail.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometInstallations.java:201-233`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/LauncherChoice.java:87-112`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:811-815`, `:1801-1802`, `:1811-1812`
25. *Move to Trash…* for one Komet; several chosen together give *Move N Komets to the Trash…*; Command-Delete does the same.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1699`, `:1704-1710`, `:1861-1863`, `:1952-1963`
26. The dialog names the Komets and the knowledge bases set to open in them, which then open in the latest Komet; *OK* moves them.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:2050-2068`, `:2075`, `:2080`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/LauncherChoice.java:104-112`
27. Knowledge bases are not changed, and a Komet can be put back from the Trash.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:2060-2061`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:1226-1243`
28. A running Komet is never moved: the button is dimmed, with the tip _Quit this Komet first._
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1862-1866`, `:1959-1970`, `:2042-2047`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometRemoval.java:32-45`
29. When the Komets moved are the only ones that can open some knowledge base, the dialog warns _After this, no installed Komet can open …_; *Cancel* keeps them, *OK* moves them anyway.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:2048-2050`, `:2069-2080`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometRemoval.java:47-62`
30. *Running* lists every Komet running on the computer, whoever started it, and is read again every five seconds.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:242`, `:1500-1511`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:81`, `:315-346`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/RunningKomets.java:192-212`
31. Each row: folder, version, start, memory claimed, process, driver port, started for.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1462-1470`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/RunningKomets.java:82-156`
32. _no answer_ beside a driver port that nothing answers on.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DriverPort.java:160-162`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:329-337`
33. The words under *Started for* come from the `ike-dashboard` command; the window's Open gives none.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/WindowCommands.java:398-416`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:1288-1300`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/RunningKomets.java:239-240`
34. A row's right-click menu: *Show the folder in Finder* (when the row has a folder), *Copy*, *Quit…*.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1477-1481`, `:1630-1648`
35. On Windows a Komet the dashboard installed is not listed.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/RunningKomets.java:192-198`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/HeapSizing.java:638-666` (see Not checked 1)
36. The Quit dialog names the Komet by version, folder and process, says what it was started for or that it may be a person's own; *Quit*; Return chooses *Cancel*.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1650-1694`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometQuit.java:292-296`
37. The dashboard asks Komet to quit as the Dock's Quit asks; Komet runs its own Quit, saves its journals and their windows and closes the knowledge base; text typed into a form and not submitted is lost.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometQuit.java:33-37`, `:61-68`, `:304-308`, `:316-337`
38. The request goes through macOS; on Windows the dashboard says to quit Komet in its own window.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometQuit.java:104-115`, `:155-158`, `:194-202`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:385-394`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:698-714`
39. A Komet showing a question in a window of its own quits when the question is answered; after 30 seconds the dashboard asks _Send the terminate signal to …?_
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometQuit.java:56`, `:177-182`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:385-389`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1557-1561`
40. What the signal does and loses.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometQuit.java:204-214`
41. The stack-trace choice, its label and its four words; it is taken before the signal.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1569-1588`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometThreads.java:87-141`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometQuit.java:221-224`, `:266-267`
42. *Leave it running* is the default (Return); *Send the terminate signal* sends it.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1562-1566`, `:1591`
43. A last dialog says whether Komet ended and where any stack trace is.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:1602-1624`; `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometThreads.java:296-317`
44. Nothing stronger is sent (`destroy`, never a forcible end; a Komet still running is reported).
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KometQuit.java:191-192`, `:242-283`

## Left out

- **Developer options** (the check box below the list) and *with the UI driver* in the Open rows: they belong to opening a knowledge base (dashboard-opening-komet). The topic explains only the Driver port column.
- **The command-line equivalents** (`komets`, `komet-trash` with `unopenable=accept`, `komet-install-folder` with `version=`, `running`, `quit` with `for=none`, `signal=terminate`, `threads=`) and `open … for=`: dashboard-command-line's.
- **Where Komets are looked for and installed** (`/Applications`, `~/Applications`, `~/Applications/IKE/Komet`; on Windows `%LOCALAPPDATA%\Programs\IKE\Komet` and others): cut for length; each Komet's detail shows its folder.
- **Install details**: a GitHub package installs on macOS only; an install location with a space in its path is refused; a Komet copied into the install location by hand, whose `komet-app.properties` source is a file, is read as built on this computer; the folder chooser's title. Edge cases or internal; cut for length.
- **Several chosen**: the detail's title _N Komets chosen_ and its line _Komet … is running. Quit it first._; the *Move to Trash did not start* refusal that Command-Delete gives for a running Komet. Covered by "never moved"; cut for length.
- **What changed when no notes are found** (_No release notes were found for this version…_ and *Releases on GitHub*), and the notes being fetched at most every ten minutes: cut for length.
- **The Komet detail's Open row** ("as" an author, its note): dashboard-opening-komet's.
- **Notices** *No Komet is installed* and *No installed Komet opens …*, and the knowledge base's own *Install Komet …* button: dashboard-notices and dashboard-opening-komet.
- **Quit internals**: the footer's _Asking … to quit …_, a process number reused by another program, the outcome when the Komet has already quit, the system not listing the Komet as an application; stack-trace file names and folders, `jcmd`, `ike-dashboard-jcmd`, the quit-signal fallback; the dashboard's own log. Internal or too detailed for this topic.
- **README history**: the trials of 2026-12-04 and their findings, issue numbers. Excluded by the brief.
- **Design topic, not built on main**: decision 7's retention (keep the newest three plus pinned versions); a Komet versions view showing each version's channel (checkpoint or release) and an *update* action; decision 8's holder record and a Running view made of live holder records (the list of processes is used instead); addition 6, starting a Komet on another Mac through the dashboard that runs there.

## Not checked

1. "On Windows, a Komet that the dashboard installed is not listed." The code reads a Komet only from a command line with arguments or from an application's own launcher (`HeapSizing.java:638-666`) and its comment says Windows gives no arguments of another process (`RunningKomets.java:196-197`). That the JDK behaves so on Windows is outside the code; the design topic says it was read from the JDK's documentation and not tried on Windows. Kept because the README states it and the code is written for it.

## Figures

### dashboard-komet-versions-view

- **State**: on a Mac, at least two Komets installed (one from a release, one older), and one Komet running on a copy of _pizza-kb_ or _ike-starter-set_, opened with `ike-dashboard open <folder> for="trying the Komet view"` so its Started for column has words. Choose *Komet* in the switch and choose the newest Komet in the list. Make sure the detail's *Open* choice and any *Knowledge bases* section show only unlicensed knowledge bases.
- **Take**: the whole window: the *Running (1)* section (table id `running-komets`), the list (id `komet-list`) with *Install from a folder…* (id `komet-install-folder`) below it, and the detail.
- **Caption**: The Komet view: the Komets running above the Komets installed, and the chosen Komet's detail.
- **Alt text**: The IKE Dashboard's Komet view. At the top, a Running section lists one Komet with its folder, version, start time, memory, process and what it was started for. Below, a list of installed Komet versions, the first marked newest, with Install from a folder at its foot; at the right, the chosen Komet's detail with its folder, an Open row, Show in Finder and Move to Trash, and a What changed section.

### dashboard-komet-versions-quit

- **State**: as above, with the Komet running on a copy of _pizza-kb_ and started with `for=` words. Right-click its row in *Running* and choose *Quit…*. Do not click *Quit*.
- **Take**: the dialog alone (title _Quit Komet_, header _Quit Komet <version> on <folder>, process <number>?_, buttons *Cancel* and *Quit*).
- **Caption**: Quit… names the Komet and says what a Quit keeps.
- **Alt text**: A dialog titled Quit Komet asking whether to quit a named Komet on a knowledge-base folder with its process number. It says when the Komet started and what it was started for, that Komet saves its journals and their windows and closes the knowledge base, and that text typed into a form and not submitted is lost. Its buttons are Cancel, the default, and Quit.
