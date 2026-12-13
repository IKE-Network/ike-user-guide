# Evidence: dashboard-knowledge-bases

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/dashboard/knowledge-bases.adoc`.
Checked against `ike-dashboard` on `main` (head `7ce3d00`, 2026-12-13; the working tree has
uncommitted changes only in `DashboardApp.java`'s menu bar, `pom.xml` and a test, none of which
this topic relies on). Paths are relative to `~/ike-dev`.

## Checked

1. The view is chosen as *Knowledge Bases* in the switch across the top of the window:
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:222`, `:349-359`.
2. It lists the knowledge bases in `~/Solor` (the default knowledge-base folder):
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardSettings.java:114`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:496`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:458-471`.
3. The list beside the chosen one's detail: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:427-431`, `:2946-2986`.
4. The Nexus window's title is *Knowledge bases on Nexus*: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:2878`.
5. One line per knowledge base, however many copies (copies grouped by artifact name):
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnowledgeBaseFamily.java:133-163`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:501`.
6. A line shows the icon and the name: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3921`, `:3938`.
7. Marks: _▲ newer version_ (Nexus has a newer build), _protobuf_ (no copy Komet opens),
   _needs newer Komet_ (no installed Komet chosen for the newest copy):
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3925-3935`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnowledgeBaseFamily.java:72-74`.
8. Komet loads protobuf files into a knowledge base and cannot open them: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3015`.
9. *Search* filters by name (artifact name or display name): `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:275`, `:389-393`.
10. *Name* and *Recent*: by name, or last opened from the Dashboard first, then by name:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:144-145`, `:2924-2931`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/OpenHistory.java` (class comment, `opened`, `lastOpened`).
11. The choice is remembered: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:241-242`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardPreferences.java:76`.
12. The banner _N newer versions on Nexus_ and its *Show*, which opens Notices:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:149`, `:314`, `:2918-2922`.
13. *↻* at the top right on every view reads `~/Solor` and asks Nexus again:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:146`, `:352-357`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:243`, `:490-560`.
14. *Not managed*, at the foot of the list, for entries whose description (name, version, icon) is missing:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:412-419`, `:481-490`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnowledgeBaseFamily.java:121-124`.
15. Its detail says what is missing and offers only *Show in Finder* and *Move to Trash…*, and to download
    a newer version to manage it: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:2988-3009`.
16. Windows words *Show in File Explorer* and *Move to Recycle Bin…*: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/Finder.java:53-64`.
17. The detail's first line: group and artifact name, number of folders and their size, and the Nexus
    state: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3025-3036`; the words _latest version_, _newer version on Nexus_
    and the state labels _not on Nexus_, _cannot tell_, _check failed_: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3664-3671`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/BuildStatus.java:30-44`.
18. Pointing at the line shows the full version (coordinate `group:artifact:version`):
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3035`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/Coordinate.java:63-64`.
19. The newer-version box says when it was published and which folders are older:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3039-3063`.
20. *Folders* is shown with more than one copy, and choosing a row sets the folder the panel acts on:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3066-3068`, `:3088-3110`.
21. The folder panel: _Folder  <name> in ~/Solor_, then kind, size, date and version:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3113-3121`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnowledgeBase.java:141-151`; kinds _Rocks_,
    _64-bit spined array_, _32-bit spined array_: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/StoreKind.java:26-32`.
22. _Open in a Komet now._ while a Komet has the folder open: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3189-3191`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/StoreLock.java:42-48`.
23. *Repositories*: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3070-3076`.
24. *Protobufs*, folded when the knowledge base has a database: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3078-3080`,
    `:3673-3680`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnowledgeBaseTree.java:52`.
25. *Knowledge bases* with *Built from* (each with its version and how it was taken) and *Included in*:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3241-3291`, `:3298-3312`; _protobuf, unreasoned_ as the description:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnowledgeBaseTree.java:211-218`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusCatalog.java:181-189`.
26. Each name is a link to its line when in `~/Solor`, else to it in the Nexus window:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3333-3356`.
27. The Open row, the Memory line and *Change…* are in the folder panel (cross-referenced):
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:3125-3218`; *Install a new copy*, *Upgrade…*, *Reinstall…*,
    *Move to Trash…* (cross-referenced): `:3051`, `:3755-3786`.
28. With nothing downloaded the detail says _No knowledge bases downloaded. Get one from Nexus to begin._:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:2973-2975`.
29. *Get from Nexus…* is under the list and opens the Nexus window: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:151`, `:362`,
    `:374-375`, `:2875-2897`.
30. Opening it asks Nexus again: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:255`, `:696-706`.
31. _Asking Nexus …_ until the first answer: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:143`, `:453-454`.
32. *Search Nexus* narrows the list: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:107-109`, `:436-444`.
33. A knowledge base opens to *Databases* (_Rocks_, _spined array_) and *Protobufs*
    (_protobuf, reasoned_, _protobuf, unreasoned_), with the headings open:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnowledgeBaseTree.java:49-58`, `:122-147`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusCatalog.java:181-189`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:464-469`.
34. *Download*, or a double-click on a database or protobuf: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:89`, `:144-162`, `:560-567`.
35. Columns *Version*, *Size*, *Deployed*, *Heap*: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:130-140`; *Heap* only for a
    database whose assembly measured it: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:410-418`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/HeapSizing.java:447-464`.
36. *Built from* lists what it was made from (knowledge bases, artifacts, files); *Included in* the
    knowledge bases whose descriptor records it; double-clicking a knowledge base there goes to it:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnowledgeBaseTree.java:133-140`, `:199-202`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:153-155`, `:477-489`.
37. _Could not ask Nexus:_ and the reason: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:703`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:513-516`.
38. A row per download above the footer with name, time run, bar, step, progress and time left:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:2444-2459`, `:2522-2580`, `:453`.
39. Three at a time, the others _Waiting_: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:84`, `:91-92`, `:442-446`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/Transfer.java:115`.
40. *Cancel* keeps the part downloaded and the next try continues: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:737`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/StoreDownload.java:95-99`,
    `ike-dashboard/ike-dashboard-download/src/main/java/network/ike/dashboard/download/MavenDataStoreDownloadTask.java:570-571`, `:650-651`.
41. A failed download says why and stays until *Close*: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:739`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:2528`, `:2562-2568`.
42. A database unpacks as `~/Solor/<artifactId>`, or beside a copy as `<artifactId>-<deploy>`; never over a
    folder: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/StoreDownload.java:74-77`, `:401-414`.
43. A protobuf goes into `~/Solor` as a zip and joins its knowledge base's line:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/StoreDownload.java:254-266`, `:370-377`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnowledgeBaseScanner.java:103-121`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnowledgeBaseFamily.java:161-163`.
44. After the download the new knowledge base is chosen in the list: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:731-735`,
    `:537-541`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:2726-2729`.
45. *Status* says _In ~/Solor_ or _Dismissed_: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:74-78`, `:312-318`.
46. *Dismiss* is offered for a knowledge base not in `~/Solor` that has a database; it stays listed and
    downloadable: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:324-341`.
47. *Undo Dismiss* is the same button for a dismissed one; Notices mentions it again:
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:80-84`, `:334-353`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:364-372`.
48. *Collections* is a menu of the collections Nexus names (and those tracked); a checked collection's
    knowledge bases are listed first; Notices names the ones not downloaded (tooltip):
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:91`, `:110-114`, `:223-228`, `:247-269`, `:446`.
49. _SOLOR_ is checked unless changed, and the choice is kept: `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardSettings.java:50`, `:120`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:288-293`, `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardPreferences.java:90`.

## Left out

- The README's *Other copies* table offering *Upgrade…*: on main it is the *Folders* table; it and every
  folder action (Upgrade, Reinstall, Install a new copy, Copy to a new folder, Mark as a trial copy,
  Copy path, Move to Trash) belong to `dashboard-knowledge-base-copies`.
- The *Open* row, *Open with*, the *Memory* line, *Change…*, *Memory…* and the *Memory* window: covered by
  `dashboard-opening-komet` (its "Memory" section), so cross-referenced rather than repeated.
- *Repositories* and remotes for change sets and preferences: `dashboard-change-sets`.
- *Browse Nexus* inside a notice, the *New on Nexus* card, the collection cards, when the checks run
  again (on start and every hour): `dashboard-notices`.
- How Nexus is searched (descriptors under any group, the repository read through, the groups icons and
  zips are asked in), the record of knowledge bases seen, and preference names (`collections`,
  `sortRecent`, `known-knowledge-bases`): internal.
- Where a downloaded protobuf's descriptor and icon are kept (`~/Solor/.ike/protobufs/<zip name>/`), and
  the manifest attributes a download writes: a hidden folder and files the person never sees.
- The Nexus login read from `~/.m2/settings.xml`: setup, not this topic's scope.
- The Nexus window's *Group*, *Collection*, *What* columns and its message line
  (_N knowledge bases on Nexus, K in SOLOR listed first_); the list's placeholders (_No managed knowledge
  bases downloaded_, _Choose a knowledge base_); the relation links' tooltips; the text shown for a
  knowledge base with only protobufs: left out for length (all built).
- Design "What the dashboard is": knowledge bases as cards with states _open in Komet …_ (with author),
  _no registry_, _newer build available_ with what changed, and actions "show its composition" and
  "update"; a *Running* view of store holders. Not built as described: main has a list with a detail,
  the open state comes from the search-index lock, not a holder record (decision 8), and no
  "what changed" for a knowledge base.
- Design decisions 17 and 23 "Not done": the main list lists only what is in `~/Solor`; a copy is matched
  to Nexus by artifact name alone. Consistent with the topic; the limitation is not stated.
- The *Projects*, *Komet* and *Service* views in the same switch: other topics (Service is in no topic of
  this book).

## Not checked

None. Every claim was confirmed in the code on main.

## Figures

### dashboard-knowledge-bases-view

- Set up: a `~/Solor` holding only unlicensed knowledge bases (such as _pizza-kb_ and _ike-starter-set_),
  or type `pizza` in the list's *Search* so only the Pizza Knowledge Base is listed. Choose
  *Knowledge Bases* in the switch, then the knowledge base, so the detail shows its first line, the
  folder panel and the *Knowledge bases* section. Before taking it, check that no name under
  *Built from* or *Included in* is a licensed terminology; if one is, scroll the detail so that section
  is out of the picture, or choose _ike-starter-set_.
- Take: the whole Dashboard window (`DashboardView`), list and detail.
- Caption: The Knowledge Bases view, with a knowledge base chosen.
- Alt text: The IKE Dashboard's Knowledge Bases view: at the left a search field, the Name and Recent
  buttons and the list of knowledge bases with Get from Nexus… beneath it; at the right the chosen
  knowledge base's icon and name, a line with its group, folders, size and latest version, and the
  panel of its folder with the Open row.

### dashboard-knowledge-bases-nexus-window

- Set up: choose *Get from Nexus…*, wait until the list replaces _Asking Nexus …_, type `pizza` in
  *Search Nexus*, open the Pizza Knowledge Base, and choose its _Rocks_ row so *Download* is enabled.
  Check that nothing under *Built from* or *Included in* names a licensed terminology; if anything does,
  fold that heading.
- Take: the whole *Knowledge bases on Nexus* window (`NexusBrowser`), with the search field and
  *Collections* at the top and *Dismiss* and *Download* at the foot.
- Caption: The Nexus window, with a knowledge base opened to its databases and protobufs.
- Alt text: The Knowledge bases on Nexus window: a Search Nexus field and a Collections menu at the top;
  a tree with the Pizza Knowledge Base opened to Databases (Rocks, spined array) and Protobufs, with
  columns for group, collection, version, size, heap, date deployed and status; Dismiss and Download
  buttons at the foot.
