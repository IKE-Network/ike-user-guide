# Evidence: dashboard-opening-komet

Topic: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/dashboard/opening-komet.adoc`
Code read on `main` of `ike-dashboard` (and, for one claim about Komet's own dialog, `main` of `ike-komet-wsr/komet-desktop`).
All paths below are relative to `~/ike-dev`; `app/` stands for `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/`.

## Checked

1. The Dashboard opens a knowledge base by starting a Komet on it, with `--kb=<path>`: `app/KometLauncher.java:168-170`, `app/KometLauncher.java:353-362`, `app/DashboardApp.java:1300-1301`.
2. That Komet is a process of its own, whose output goes to a log so the Dashboard can quit while it runs: `app/KometLauncher.java:28-31`, `app/KometLauncher.java:357-361`.
3. Closing the Dashboard leaves it running: the window's `stop()` stops only a tinkar-service the Dashboard started, and touches no Komet: `app/DashboardApp.java:421-437`.
4. The view is named *Knowledge Bases*: `app/DashboardView.java:222`.
5. The knowledge base's detail has a row that starts with *Open* (a default button), for the chosen folder: `app/DashboardView.java:3113`, `app/DashboardView.java:3124-3129`, `app/DashboardView.java:3022-3023`, `app/DashboardView.java:3069`.
6. The row reads as one sentence, *Open*, in a Komet (label _in_), as an author (label _as_): `app/DashboardView.java:3130-3132`, `app/DashboardView.java:3170-3174`, `app/DashboardView.java:2643-2647`.
7. Choosing *Open* starts the Komet the row shows: `app/DashboardView.java:3129`, `app/DashboardView.java:2942-2944`, `app/DashboardApp.java:244`, `app/DashboardApp.java:1280-1313`.
8. The footer says _Opening <folder> in Komet <version> with <heap>_ (heap text such as _4 GB heap_): `app/DashboardApp.java:1305-1307`, `app/HeapSizing.java:202-204`, `app/HeapSizing.java:763-767`.
9. *Show last log*, beside the footer, opens the log of the Komet last started, which is that Komet's output: `app/DashboardView.java:172`, `app/DashboardView.java:440-446`, `app/DashboardView.java:2762-2765`, `app/DashboardApp.java:1304`, `app/KometLauncher.java:356-359`.
10. Komet then opens its author screen, where the person signs in; no password is passed: `app/KometLauncher.java:29-31`, `app/OpenAs.java:33-35`, `app/OpenAs.java:185-188`.
11. With more than one folder, the detail shows the *Folders* table, and the panel below acts on the folder chosen there (the newest until another is chosen): `app/DashboardView.java:124`, `app/DashboardView.java:3066-3069`, `app/DashboardView.java:3084-3110`, `app/DashboardView.java:3021-3023`.
12. Double-clicking a folder opens it: `app/DashboardView.java:3737-3741`.
13. A folder's right-click menu has *Open*, *Open with* and *Memory…*: `app/DashboardView.java:3736`, `app/DashboardView.java:3788-3812`.
14. *Open* on the menu opens it as the row does (same Komet choice, same `open` path): `app/DashboardView.java:3796-3800`, `app/DashboardView.java:2942-2944`.
15. *Open with* lists every installed Komet that reads the folder, and opens it in the one chosen without changing the pin: `app/DashboardView.java:3802-3809` (calls `onOpen` directly; no call to `pins.pin`).
16. *Memory…* opens the Memory window: `app/DashboardView.java:3810-3812`, `app/DashboardApp.java:1483-1497`.
17. The choice after _in_ sets the Komet the knowledge base opens in, whichever folder (the pin is keyed by the knowledge base, not the folder): `app/DashboardView.java:3134-3135`, `app/DashboardView.java:3161-3169`, `app/KometPins.java:21-25`, `app/KometPins.java:58-75`.
18. *Latest Komet* shows its version as _Latest Komet (<version>)_ and follows each new install (no pin kept): `app/DashboardView.java:3141-3143`, `app/DashboardView.java:3168-3169`, `app/LauncherChoice.java:87-92`, `app/KometInstallations.java:231-233`.
19. A version is listed as _Komet <version>_ and stays until changed: `app/KometInstallation.java:59-61`, `app/DashboardView.java:3144`, `app/DashboardView.java:3168-3169`, `app/LauncherChoice.java:104-112`.
20. The choice lists every installed Komet that can open the knowledge base: `app/DashboardView.java:3136`, `app/DashboardView.java:3144`, `app/LauncherChoice.java:121-142`.
21. A Komet built on this computer is listed as _built on this computer_ and is never the latest; a knowledge base opens in it only when chosen: `app/KometInstallation.java:40`, `app/KometInstallation.java:59-61`, `app/LauncherChoice.java:21-25`, `app/LauncherChoice.java:87-92`, `app/KometInstallations.java:231-233`.
22. When no installed Komet can open it, *Open* is dimmed and the panel says what it needs, such as _Needs Komet 26.1021 or later._: `app/DashboardView.java:3128`, `app/DashboardView.java:3192-3198`, `app/LauncherChoice.java:35`, `app/LauncherChoice.java:76-78`.
23. The choice after _as_ comes from the file of authors, `~/.ike/authors.properties`: `app/Authors.java:37`, `app/Authors.java:305-308`, `app/DashboardView.java:2604-2611`.
24. The file names the person and may name the assistant: `app/OpenAs.java:91-96`, `app/OpenAs.java:28-32`.
25. The two choices read _<person>, assisted by <assistant>_ and _<person>, with no assistant_: `app/OpenAs.java:134-138`.
26. With the assistant: the person's own work is committed as them, the assistant's as the assistant, with the person as committer; with no assistant, every commit names the person, the assistant's work included (the choice's own tooltip text): `app/OpenAs.java:145-158`, `app/DashboardView.java:2639`.
27. The choice is kept for each folder, and a new folder starts with the assistant: `app/OpenAsChoices.java:21-28`, `app/OpenAsChoices.java:63-83`, `app/OpenAs.java:84-96`.
28. A file that names no assistant gives the person's name alone (a label, not a choice): `app/OpenAs.java:91-96`, `app/DashboardView.java:2613-2616`.
29. With no file, or one that cannot be used, the row ends at the Komet, and Komet commits under the name in git's configuration: `app/DashboardView.java:2593-2609`, `app/DashboardView.java:2671-2681`, `app/KometLauncher.java:38-41`.
30. From Komet 26.1122.2027 on, Komet is given `--user=<person>`, so its author screen opens with the person selected where the knowledge base has them as a user: `app/OpenAs.java:57-66`, `app/OpenAs.java:160-168`, `app/OpenAs.java:185-203`, `app/KometLauncher.java:43-47`.
31. The *Memory* line under the row says what the folder opens with and whether it fits, such as _Memory 20 GB heap · fits beside what is running_ (the code puts two spaces around each part): `app/DashboardView.java:3212-3218`, `app/HeapView.java:52-71`, `app/HeapView.java:80-94`.
32. Fitting is judged beside every Komet running on the computer, whoever started it: `app/HeapSizing.java:255-272`, `app/HeapSizing.java:404-427`.
33. When it does not fit, opening first asks in a window titled *Memory*: `app/DashboardApp.java:1281-1286`, `app/HeapView.java:143-176` (title at `app/HeapView.java:166`).
34. The question says what is needed and what is free, such as _<name> needs 24 GB; 10 GB is free beside what is running._: `app/HeapSizing.java:511-514`.
35. When closing other Komets would make room, it names them: `app/HeapSizing.java:516-520`.
36. Its buttons are *Cancel*, *Open with <size it needs>* and *Open with <less>*: `app/HeapView.java:150-160`.
37. *Cancel* opens nothing (the footer says _Did not open <folder>_): `app/HeapView.java:172-174`, `app/DashboardApp.java:1283-1286`.
38. Opening with all it needs may let the Komets together claim more memory than the computer has: `app/HeapSizing.java:519-520`.
39. Less is offered only when the folder's kind is *Rocks*, which keeps its data off the heap, and may run out under a heavier load: `app/HeapSizing.java:505-508`, `app/HeapSizing.java:521-523`, `app/StoreKind.java:32`.
40. A spined-array knowledge base keeps all of its data on the heap and is never offered less: `app/HeapSizing.java:505-508`, `app/HeapSizing.java:524-525`.
41. *Change…*, beside the Memory line, and *Memory…*, on a folder's menu, open the *Memory* window: `app/DashboardView.java:3213-3214`, `app/DashboardView.java:3810-3811`, `app/DashboardApp.java:1483-1497`.
42. Under *This store*, clearing *Use what it needs* gives the folder a heap of its own (and a cache for Rocks), kept on this computer for that folder: `app/HeapView.java:203-219`, `app/HeapView.java:253`, `app/HeapSizing.java:584-588`, `app/HeapSizing.java:601-607`.
43. *Every store* sets the rule for every store: `app/HeapView.java:221-237`, `app/HeapView.java:254`, `app/DashboardApp.java:1490`.
44. The UI driver lets a session press a button in a running Komet and take a picture of a window, through a port only programs on the same computer can reach: `app/DriverPort.java:28-35`, `app/DriverPort.java:66-77`.
45. *Developer options* is a check box at the foot of the *Komet* view's list: `app/DashboardView.java:213`, `app/DashboardView.java:224`, `app/DashboardView.java:1724-1734`.
46. The Dashboard keeps that setting: `app/DashboardApp.java:233-237`, `app/DashboardPreferences.java:94`.
47. With it on, every Open row ends with the check box *with the UI driver*: `app/DashboardView.java:667-680`, `app/DashboardView.java:3177`, `app/DashboardView.java:1848`.
48. Opening with it ticked gives Komet a port the system chooses, on the loopback address, and the footer gives the port: `app/DashboardApp.java:1289-1299`, `app/DashboardApp.java:1307`, `app/DriverPort.java:73-77`.
49. A Komet with no UI driver ignores the port; within 30 seconds the footer says whether a UI driver answers, or that Komet ended first: `app/DriverPort.java:36-39`, `app/DriverPort.java:46`, `app/DashboardApp.java:1309`, `app/DashboardApp.java:1320-1332`, `app/DriverPort.java:142-150`.
50. A Komet that takes no option from the Dashboard cannot be given a port, and is not opened (the footer says so): `app/DashboardApp.java:1290-1294`, `app/KometLauncher.java:284-303`.
51. The tick is not kept: it starts cleared each time the Dashboard starts: `app/DashboardView.java:215`, `app/DashboardView.java:672-676` (no preference is written for it).
52. A folder is open in one Komet at a time; the panel then says _Open in a Komet now._: `app/DashboardView.java:3189-3191`, `app/StoreLock.java:26-32`, `app/StoreLock.java:48-65`, `app/WindowCommands.java:479-481`.
53. Opened again from the window, the Dashboard starts Komet all the same (no refusal in the window's open): `app/DashboardApp.java:1280-1313`, `app/WindowCommands.java:474`.
54. That Komet says _This datastore is open in another process_ and points to its own picker instead: `ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppPages.java:308-314`, `ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppPages.java:328-333`.
55. A trial copy opens like any folder (nothing in the open path reads the trial note), and its panel says what it is for, such as _Trial copy for: <purpose>._: `app/DashboardView.java:3122`, `app/TrialCopy.java:138-141`, `app/DashboardApp.java:1280-1313`.
56. The window does not ask what a Komet is started for (the window's open passes no purpose): `app/DashboardApp.java:1300-1301`, `app/KometLauncher.java:353-362`.
57. The `open` command takes those words with `for=`: `app/WindowCommands.java:48`, `app/WindowCommands.java:53`, `app/WindowCommands.java:93`, `app/WindowCommands.java:466`.

## Left out

- The *Komet* view, its own Open row (_in this Komet_), *Install from a folder…*, the *Running* list and *Quit…* (README:60-73, 215-267, 322-335; `app/DashboardView.java:1786-1857`): another topic's, `dashboard-komet-versions`, which the topic cross-references.
- Installing a Komet from the folder panel (*Install Komet <version>*, `app/DashboardView.java:3199-3210`) and the list's _needs newer Komet_ mark (`app/DashboardView.java:3932-3934`): cut for length; installing is `dashboard-komet-versions`'s.
- A pinned version that is no longer installed: the choice lists _Komet <version>, not installed_ and the panel says it opens in the latest until another is chosen (`app/DashboardView.java:3145-3147`, `app/DashboardView.java:3182-3188`): cut for length.
- The line that says a Komet older than 26.1122.2027 does not read a choice of no assistant (`app/DashboardView.java:2658-2663`), and the line naming a file of authors that cannot be used, with its reason (`app/DashboardView.java:2671-2681`): cut for length.
- The *Recent* order of the list, which puts the knowledge bases opened last first (`app/DashboardView.java:2924-2930`, `app/DashboardApp.java:1302-1303`): belongs to `dashboard-knowledge-bases`; cut for length.
- How to write the file of authors, its keys, `person.earlier`, git's four variables, `IKE_ASSISTANT`, and the `authors` command (README:337-403): internals, and not this topic's.
- The terms of the heap rule (the shares, the reasoner's room, the reserve, *Restore the defaults*, the provisional note), and the memory line's variants (_as measured at assembly_, _set for this store_, _fixed by Komet …_) (`app/HeapView.java:87-93`, `app/HeapView.java:221-260`): detail beyond a task topic; cut for length.
- A Komet whose launcher fixes its heap at 42 GB, where the Memory window offers the full size and says so (`app/HeapSizing.java:412-414`, `app/HeapSizing.java:531-534`): an older-Komet edge case.
- On Windows, a person's name with characters other than letters, digits, spaces and `.,'-` is not passed with `--user` (`app/OpenAs.java:190-219`): an edge case.
- The system property `driver.port`, that the Dashboard sends nothing through the port, and the request inbox (README:312-319): internals.
- Lucene's `write.lock` as the sign that a store is open (README:76-78): internal.
- The command line's `open` with `komet=`, `assistant=`, `memory=`, `driver` and its refusal of an open folder (README:185-213): another topic's, `dashboard-command-line`.
- Making a trial copy (*Copy to a new folder…*, *What is it for?*, *Mark as a trial copy…*) (README:285-302): another topic's, `dashboard-knowledge-base-copies`.
- Design decision 7: a capabilities file in each Komet saying what it reads, a pin recorded in the store's manifest, and a warning before a launch that would upgrade a store (`ike-lab-documents/.../dev/ike-dashboard.adoc:1353-1395`): not built on main; `app/LauncherChoice.java:26-30` says one version rule stands in, and the pin is kept in the Dashboard's preferences (`app/KometPins.java:21-25`). No upgrade warning on open was found.
- Design decision 8: a holder record beside the Lucene lock (`ike-lab-documents/.../dev/ike-dashboard.adoc:1397`): not built on main; `app/RunningKomets.java:40` says it is not replaced, and the window reads the Lucene lock (`app/StoreLock.java`).
- Design decision 10's rationale and inputs (`ike-lab-documents/.../dev/ike-dashboard.adoc:1550-1610`): design rationale.

## Not checked

- None of the topic's claims. One note: the scope asked "whether the Komet Assistant is offered". The Dashboard's choice does not hide or show the Komet Assistant; it decides who the assistant's work is committed as (`app/OpenAs.java:145-158`; Komet reads `IKE_ASSISTANT` only in `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/CommitAuthors.java:92-94`). The topic says only that.

## Figures

### dashboard-opening-komet-open-row

- State: *Knowledge Bases* view; choose _pizza-kb_ (or _ike-starter-set_) in the list, with a file of authors at `~/.ike/authors.properties` that names a fictional person _Robin Example_ and an assistant _Robin's Claude_, at least two Komets installed, and *Developer options* off.
- Take: the chosen folder's panel only (the rounded panel with the bold _Folder_ line at its top), showing the *Open* button, _in_ with the Komet choice reading _Latest Komet (<version>)_, _as_ with the choice reading _Robin Example, assisted by Robin's Claude_ (id `open-as`), and the *Memory* line with *Change…* beneath.
- Caption: The Open row of a folder: Open, in a Komet, as an author.
- Alt text: The panel of a knowledge base's folder. Its first line names the folder. Below it a row reads Open, in Latest Komet, as Robin Example, assisted by Robin's Claude, and under the row a Memory line says the heap it opens with fits beside what is running, with a Change link.

### dashboard-opening-komet-memory-question

- State: *Knowledge Bases* view. First open another knowledge base, so one Komet is running. Then choose a knowledge base whose folder's kind is _Rocks_ (a made-up or public one, never a licensed one), and make it not fit beside that Komet while still fitting on the computer: in *Memory…* clear *Use what it needs* and give a heap larger than what is free beside the running Komet but smaller than what the computer gives Komet (the Memory line's tooltip gives both figures). Then choose *Open*. Both *Open with* buttons and the list of running Komets show only in this state (`app/HeapSizing.java:503-520`); with no Komet running, a Rocks folder that is too large gets *Cancel* and the smaller size alone.
- Take: the *Memory* dialog alone, showing its header (_<name> needs N GB; M GB is free beside what is running._), the list of running Komets, and the buttons *Cancel*, *Open with <less>* and *Open with <full>*.
- Caption: Opening a knowledge base that does not fit beside the Komets running.
- Alt text: A dialog titled Memory. It says the knowledge base needs more memory than is free beside what is running, lists a running Komet whose closing would make room, warns that opening anyway can claim more memory than the computer has, and offers Cancel and two Open with buttons, one with less memory and one with all it needs.
