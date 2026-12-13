# Evidence: dashboard-knowledge-base-copies

Topic: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/dashboard/knowledge-base-copies.adoc`
("Upgrading, copying and removing a knowledge base", task). Read against the Dashboard on `main`.
All paths are relative to `~/ike-dev`; `app/` stands for
`ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/`.

## Checked

1. Several folders of one knowledge base in `~/Solor`, grouped as one knowledge base (by the artifact a
   folder's descriptor names, else its name without copy suffixes): `app/KnowledgeBaseFamily.java:28-37`,
   `:155-163`. Each folder a copy with its own change sets: `app/DashboardView.java:3108-3109`,
   `app/DashboardView.java:3604-3607`.
2. A dialog names the folder as `pizza-kb in ~/Solor` (`whereShown`): `app/KnowledgeBase.java:141-151`, used in
   `app/DashboardView.java:3428`, `:3605`, `:3656`.
3. Nothing is written over: a download refuses an existing folder `app/StoreDownload.java:192-220`, `:401-414`;
   a copy refuses a taken name `app/StoreCopy.java:81-83`, `:142-147`; an upgrade swaps by rename
   `app/StoreUpgrade.java:457-469` and leaves a conflicting file where it was `app/StoreUpgrade.java:414-446`;
   removal goes to the Trash `app/Finder.java:24-28`, `:98-121`.
4. Windows words: _Recycle Bin_ for Trash, _File Explorer_ for Finder: `app/Finder.java:53-64`.
5. The *Folders* table appears only with more than one folder: `app/DashboardView.java:3066-3068`; its heading
   `FOLDERS = "Folders"` `app/DashboardView.java:124`, `:3105`.
6. *Version* column with _latest version_ / _older version_: `app/DashboardView.java:3090-3092`, `:3685-3692`.
   *Trial copy for* column, shown when a folder is a trial copy: `app/DashboardView.java:3094-3096`.
7. Choosing a row makes it the folder the panel beneath acts on; the newest is chosen until another is:
   `app/DashboardView.java:3021-3023`, `:3097-3103`, `:3069`. Right-click a row for a menu of the same actions:
   `app/DashboardView.java:3736`, `:3788-3855`.
8. _A newer version is on Nexus_ box: `app/DashboardView.java:3039-3064` (text at `:3046-3047`).
9. *Upgrade…* is offered for each folder behind the newest version: `app/DashboardView.java:3706-3712`,
   `:3763-3772` (panel), `:3814-3819` (row menu).
10. Upgrade needs Komet 26.1107.1831 or later: `app/LauncherChoice.java:43`; button disabled with tooltip
    `app/DashboardView.java:3765-3770`; panel note `:3220-3223`; `app/DashboardApp.java:755-759`.
11. A notice's *Upgrade* asks inside its card: `app/Notices.java:224-232`, `app/DashboardView.java:2306-2316`,
    `:2369-2373`.
12. The dialog lists the steps and offers Cancel and OK: `app/DashboardView.java:3388-3437` (buttons `:3398`).
13. Download into `<folder>.upgrade` beside the folder; change sets, preferences and repositories move into
    it: `app/StoreUpgrade.java:50-51`, `:96-98`; `app/DashboardView.java:3429-3431`;
    `app/DashboardApp.java:789-793`.
14. Komet checks in the background that every change set loads: `app/DashboardView.java:3432`;
    `app/DashboardApp.java:803`, `:921-939` (phase text `:932`).
15. If all load, the new folder takes the name and the old one goes to the Trash as `<folder>.previous`, where it
    can be restored: `app/StoreUpgrade.java:53-57`, `:107-109`, `:457-469`; `app/DashboardApp.java:863-881`;
    `app/DashboardView.java:3433-3434`.
16. The other folders are not changed: `app/DashboardView.java:3435-3436`.
17. Progress at the foot of the window with *Cancel*; cancel leaves the folder as it was:
    `app/DashboardView.java:453`, `:2522-2549`; `app/DashboardApp.java:779-780`, `:888-890`, `:804-809`.
18. What is carried: change sets of knowledge, shared and local data, those set aside, the preferences, every
    other git repository, a trial copy's note: `app/StoreUpgrade.java:59-73`, `:75-76`, `:374-411`
    (trial note `:396-401`).
19. Change sets of documents saved in files stay behind, because Komet reads them again from the files:
    `app/StoreUpgrade.java:81-85`, `:405-406`.
20. Refused change sets dialog: header _A change set could not be loaded into the new version_ (or a count), and
    for each the file, what it contains, who packaged it and when, and why: `app/DashboardView.java:960-1022`;
    `app/RefusedChangeSets.java:109-148`.
21. *Show Details* shows Komet's report: `app/DashboardView.java:952`, `:972` (the label is JavaFX's own for a
    dialog's expandable content).
22. *Cancel upgrade* leaves the folder as it was: `app/DashboardView.java:962`, `:1020`;
    `app/DashboardApp.java:825-832`.
23. *Set aside and upgrade* moves them into `unprocessedChangeSets`, which Komet does not load, checks the rest
    again, finishes; they stay through later upgrades: `app/DashboardView.java:963`, `:1017-1020`;
    `app/RefusedChangeSets.java:41-42`, `:191-218`; `app/DashboardApp.java:833-847`;
    carried by later upgrades `app/StoreUpgrade.java:71-73`.
24. A change set in a repository shared through a remote cannot be set aside (only *Cancel upgrade* is offered):
    `app/DashboardApp.java:941-965`; `app/DashboardView.java:973`.
25. A check that fails another way keeps `<folder>.upgrade` beside the folder to look at:
    `app/DashboardApp.java:848-861`.
26. *Reinstall…* moves the folder to the Trash with change sets, preferences and repositories, and downloads the
    latest version under the same name: `app/DashboardView.java:3622-3661`, `:3773-3778`;
    `app/DashboardApp.java:967-1024`.
27. *Install a new copy* beside _A newer version is on Nexus_ downloads into a folder of its own and leaves the
    others as they are: `app/DashboardView.java:3051-3060`; `app/StoreDownload.java:74-77`, `:401-414`;
    `app/NoticeAction.java:75-87`.
28. *Copy to a new folder…* steps: button and menu item `app/DashboardView.java:3759-3761`, `:3836-3842`;
    dialog `:3548-3596` (*New folder name* `:3573`, *What is it for?* `:3524`, prompt _Empty for an ordinary
    copy_ `:3561`, button *Copy* `:3552`); name offered `pizza-kb Copy`, `pizza-kb Copy 2` `app/StoreCopy.java:46-60`.
29. The copy contains everything, and each folder is then upgraded on its own: `app/DashboardView.java:3604-3608`;
    `app/StoreCopy.java:31-37`, `:142-164`; `app/DashboardApp.java:1026-1069`.
30. On a Mac the copy is cloned, so quick and taking no more space until one side changes:
    `app/StoreCopy.java:35-36`, `:150`, `:166-177` (`cp -c`; the space behaviour is the file system's clone, as the
    class comment says).
31. A copy with an answer is a trial copy, made to try one thing; a small file records purpose, date, maker and
    source: `app/DashboardView.java:3615-3619`; `app/TrialCopy.java:35-46`, `:264-273`;
    `app/DashboardApp.java:1032-1034`.
32. The folder's panel shows _Trial copy for: … Made <date> by <name>, from <folder>._:
    `app/TrialCopy.java:132-141`; `app/DashboardView.java:3122`.
33. An upgrade keeps a trial copy one: `app/StoreUpgrade.java:396-401`. A copy of a trial copy is ordinary unless
    given its own answer: `app/StoreCopy.java:130-135`, `:154-157`.
34. *Mark as a trial copy…* on a row's right-click menu in *Folders*, for a folder that is not yet one:
    `app/DashboardView.java:3843-3848`, `:3476-3535`; `app/DashboardApp.java:348-367`.
35. A notice counts trial copies older than two weeks: `app/TrialCopy.java:53-57`, `:307-316`.
36. *Move to Trash…* first names unsaved work: change sets in no git repository or of local data, files not
    committed, commits not pushed, repositories with no remote: `app/DashboardView.java:3857-3884`;
    `app/UnsavedWork.java:72-103`, `:112-169`.
37. With such work Return cancels; *Move to Trash* moves it with the folder: `app/DashboardView.java:3867`,
    `:3872-3878`; `app/UnsavedWork.java:97-100`.
38. A refusal says the action _did not start_, with what to do: `app/DashboardView.java:936-947`.
39. Upgrade, Reinstall, Copy and Move to Trash refuse a folder a Komet has open, with
    _pizza-kb is open in Komet. Quit Komet, then try again._: `app/StoreLock.java:26-33`, `:73-75`;
    `app/DashboardView.java:3377`, `:3443-3451`, `:3455`, `:3624`, `:3858`; `app/StoreUpgrade.java:137-142`;
    `app/StoreCopy.java:97-104`; `app/DashboardApp.java:1256-1261`.
40. Upgrade, Reinstall and Copy refuse while Komet is still writing a change set:
    `app/StoreUpgrade.java:143-152`; `app/StoreCopy.java:105-114`; Reinstall uses the same refusals
    `app/DashboardApp.java:976`.
41. Upgrade and Reinstall refuse files not committed and commits not pushed, naming each repository:
    `app/StoreUpgrade.java:153-163`; `app/DashboardApp.java:763`, `:976`.
42. A folder that is itself a git repository cannot be upgraded; use *Install a new copy*:
    `app/StoreUpgrade.java:171-184`; `app/DashboardApp.java:762`.
43. A `<folder>.upgrade` left beside the folder stops Upgrade and Reinstall until moved to the Trash; when it
    contains work not in the folder, move that work to the same place first, replacing nothing:
    `app/StoreUpgrade.java:164-167`, `:186-202`, `:204-252`. The `.upgrade` folder is not listed in the Dashboard,
    so the Finder is where it is reached: `app/StoreUpgrade.java:111-120`, `app/KnowledgeBaseScanner.java:85`.

## Left out

- The README's and the design's _Other copies_ table: the screen calls it *Folders* (`app/DashboardView.java:124`),
  and the topic uses the screen's word. The README's wording is older than the code.
- Folder names of the change-set kinds (`changeSets`, `sharedChangeSets`, `localChangeSets`,
  `instanceChangeSets`, `fileChangeSets`, `ephemeralChangeSets`): their meaning is `dashboard-change-sets`'s; the
  topic names the kinds in words. Only `unprocessedChangeSets`, which the screen shows, is named.
- The trial copy's file name `.ike-trial-copy.properties`, the partial copy `<name>.copying`, the search index's
  lock `lucene/write.lock`, Komet's `--load-change-sets` run: internal.
- Three transfers at a time and one Komet check at a time (`app/DashboardApp.java:84`, `:104`, `:924`): the
  first is in `dashboard-knowledge-bases`; the second was cut for length.
- An upgrade stopped because the new version has a file of the same name with other contents
  (`app/DashboardApp.java:794-801`): built, cut for length.
- A `.previous` that the Trash will not take is left beside the folder and said so (`app/DashboardApp.java:870-877`):
  built, cut for length.
- The copy dialog's name checks (_Give the new folder a name._, names ending `.upgrade`, `.copying`, `.previous`
  reserved, a name already taken) and the 80-character limit of *What is it for?* (`app/StoreCopy.java:69-85`,
  `app/TrialCopy.java:196-200`): built, cut for length.
- The *Mark as a trial copy* dialog's own words and the marked date (`app/DashboardView.java:3491-3535`,
  `app/TrialCopy.java:73-79`): cut for length.
- The Reinstall dialog's statement of the folder's size, and the Move to Trash dialog's words when nothing is
  unsaved, or when git is not found (`app/UnsavedWork.java:85-92`, `:135-139`): cut for length.
- The disabled buttons and _Upgrading …_ while an upgrade runs (`app/DashboardView.java:3756-3782`): the notice
  side is in `dashboard-notices`.
- Where *Install a new copy* puts the folder (`<artifactId>`, or `<artifactId>-<version>` beside a copy):
  `dashboard-knowledge-bases` describes it; cross-referenced.
- *Open*, *Open with*, *Memory…*, *Show in Finder*, *Copy path* on the row menu and panel: other topics
  (`dashboard-opening-komet`, `dashboard-knowledge-bases`).
- The trial-copies notice, its list and moving several folders at once: `dashboard-notices`.
- The command line's `copy`, `trash`, `for=`, `by=assistant`, `unsaved=trash`: `dashboard-command-line`.
- Folders the Dashboard does not manage, with only *Show in Finder* and *Move to Trash…*:
  `dashboard-knowledge-bases`.
- Design (`dev-ike-dashboard`, decision 20): refusing while a holder record is live or while the manifest does
  not say `Ike-Uncommitted-Stamps: 0` — not built on main (no such check in `app/StoreUpgrade.java:134-169`).
  _Upgrade all_ and the _Upgrade change sets_ notice — withdrawn, not built. The Registry's load registrations
  and how Komet loads carried change sets at open — Komet's internals. Rationale and quoted words — design.
- Design: Reinstall "warns" when a repository has work not pushed; on main it refuses (described as built).

## Not checked

- None. Two claims rest on behaviour outside the Dashboard's code and are noted in Checked: the space a clone
  takes (item 30, the file system's), and the words _Show Details_ (item 21, JavaFX's own label for expandable
  content, named in the code's comment).

## Figures

### dashboard-knowledge-base-copies-folders

- Set up: in `~/Solor`, two folders of _pizza-kb_ (or _ike-starter-set_; no licensed knowledge base):
  `pizza-kb` and `pizza-kb Copy`, the second made with *Copy to a new folder…* and *What is it for?*
  _the new reading view_. Make the copy under a file of authors that names _Robin Example_ (or a computer
  account of that name), so no real person's name shows. In the *Knowledge Bases* view choose pizza-kb, then
  choose the `pizza-kb Copy` row in *Folders*.
- Take: the detail pane from the *Folders (2)* titled pane down to the folder panel's action row
  (*Show in Finder*, *Copy to a new folder…*, *Reinstall…*, *Move to Trash…*).
- Caption: Two folders of one knowledge base, one of them a trial copy.
- Alt text: The detail of pizza-kb with a Folders table of two rows, pizza-kb and pizza-kb Copy, whose Trial copy
  for column says the new reading view; beneath it the chosen folder's panel, its trial copy line, and the
  buttons Show in Finder, Copy to a new folder, Reinstall and Move to Trash.

### dashboard-knowledge-base-copies-upgrade

- Set up: a folder of _pizza-kb_ older than the newest version on Nexus, and a Komet 26.1107.1831 or later
  installed. Choose the folder, then *Upgrade…*. Take the picture, then choose *Cancel*.
- Take: the dialog window alone (title _Upgrade_, header _Upgrade … to the latest version?_, the four numbered
  steps, *Cancel* and *OK*).
- Caption: What an upgrade does, before it starts.
- Alt text: The Upgrade dialog, asking whether to upgrade pizza-kb to the latest version, listing four steps:
  download into pizza-kb.upgrade, move the change sets, preferences and repositories into it, check in Komet that
  every change set loads, then rename it and move the old version to the Trash; with Cancel and OK.

### dashboard-knowledge-base-copies-copy

- Set up: choose a folder of _pizza-kb_, then *Copy to a new folder…*. Leave *New folder name* as offered
  (_pizza-kb Copy_) and type _the new reading view_ in *What is it for?*. Take the picture, then choose *Cancel*.
- Take: the dialog window alone (title _Copy to a new folder_, the two fields, the muted note under them,
  *Cancel* and *Copy*).
- Caption: Copying a folder as a trial copy.
- Alt text: The Copy to a new folder dialog for pizza-kb, with New folder name pizza-kb Copy, What is it for? the
  new reading view, a note that a copy with an answer is a trial copy, and the buttons Cancel and Copy.
