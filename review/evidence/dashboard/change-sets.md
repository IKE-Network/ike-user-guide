# Evidence: dashboard-change-sets (Change sets and their repositories)

Topic: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/dashboard/change-sets.adoc`.
Code read: `ike-dashboard` on `main` (7ce3d00, with uncommitted edits to `DashboardApp.java` and `pom.xml` that
do not touch repositories or change sets). Paths below are relative to `~/ike-dev`; `app/` stands for
`ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/`.

## Checked

1. Komet writes change sets into folders inside a knowledge base's folder: an upgrade refuses while Komet is
   still writing a `.spool` in one of them — `app/StoreUpgrade.java:143-150`; the change-set folders are resolved
   inside the store — `app/StoreUpgrade.java:66-71`, `app/UnsavedWork.java:182-200`.
2. "Each folder of a knowledge base is a separate copy with its own change sets" — the window's words under the
   Folders table, `app/DashboardView.java:3108`.
3. Some are git repositories that sync with a remote — `app/RepositorySync.java:34-39`.
4. The Dashboard lists the repositories, gives the change sets and the preferences a remote, and puts sync cards on
   Notices — `app/DashboardView.java:3070-3076`, `app/RepositoriesSection.java:143-147`, `app/Notices.java:152-182`.
5. Knowledge change sets are in `changeSets`, shown as _change sets_ — `app/RepositorySync.java:65-66`,
   `app/RepositorySync.java:206-215`.
6. Komet's sync shares them with the others who author the knowledge base — the window's words
   `app/RepositoriesSection.java:220`; `app/RepositoryRemote.java:35-38`; `app/Notices.java:192`.
7. Shared data is in `sharedChangeSets`, shown as _shared data_, kept by Komet's sync in a repository of its own
   with the change sets' remote on the branch `shared` — `app/RepositorySync.java:68-72` (a comment in the
   Dashboard's code describing Komet's sync; the Komet book's `komet-kinds-of-data` says the same);
   `app/RepositorySync.java:211`; `app/Notices.java:192`.
8. Local data, such as a conversation with the assistant, does not sync with the knowledge base; its change sets
   are only in this folder — the window's words `app/UnsavedWork.java:128-130`; in no repository —
   `app/StoreUpgrade.java:58-64`.
9. Set-aside change sets are in `unprocessedChangeSets` and Komet does not load them — the window's words
   `app/DashboardView.java:1017-1019`; `app/RefusedChangeSets.java:42`.
10. Change sets of documents saved in files: Komet reads the documents from their files again, so they are not
    counted as unsaved work and an upgrade leaves them behind — `app/UnsavedWork.java:31-33`,
    `app/StoreUpgrade.java:81-85`.
11. Preferences are in `preferences`, yours alone: window layout, journals, conversations with the assistant —
    the window's words `app/RepositoriesSection.java:216-219`; `app/RepositorySync.java:74-75`.
12. Preferences reach no one until given a remote and sent: nothing sends them by itself —
    `app/RepositoryRemote.java:269-273`, `app/RepositoriesSection.java:123-134`, `app/RepositoriesSection.java:318`.
13. The *Knowledge Bases* view — `app/DashboardView.java:222`; choosing a knowledge base shows its detail —
    `app/DashboardView.java:379-388`.
14. The heading *Repositories* and the lines under it — `app/DashboardView.java:3070-3076`.
15. Only the newest folder of each knowledge base is read: the check runs on `family.latest()` alone —
    `app/DashboardApp.java:581-585`; the detail draws the chosen folder's recorded state, which only that check
    records — `app/DashboardView.java:916-918`, `app/DashboardView.java:3070`; `setSync` is called only from the
    check, `app/DashboardApp.java:596`, `app/DashboardApp.java:607`.
16. Line form _Change sets · branch main · everything committed · has a remote_, with _N files not committed_,
    _no remote yet_, _N commits not pushed_ — `app/RepositoriesSection.java:191-208`; the label capitalized —
    `app/RepositoriesSection.java:192-193`.
17. Change sets or preferences that are no repository yet say _not a git repository yet_ —
    `app/RepositoriesSection.java:194-196`, `app/RepositorySync.java:87-120`, `app/DashboardApp.java:593-594`.
18. Any other repository is shown by its path in the folder — `app/RepositorySync.java:206-215`.
19. Read when the Dashboard starts, on Refresh, and every hour — `app/DashboardApp.java:310-314`,
    `app/DashboardApp.java:78`, `app/DashboardApp.java:552-559`; the Refresh button is `↻` with the tooltip
    _Refresh: …_ — `app/DashboardView.java:146`, `app/DashboardView.java:354`.
20. It asks each remote whether it has commits the folder lacks and pulls nothing: `ls-remote`, then a fetch only to
    count — `app/RepositorySync.java:256-282`.
21. Needs git: without it the check returns and nothing is listed — `app/DashboardApp.java:577-580`.
22. *Add remote…* is offered for the change sets and the preferences while they have no remote, repository or not —
    `app/RepositoriesSection.java:143-147`, `app/RepositoriesSection.java:160-173`.
23. Change sets: the repository the other authors share, or an empty one — the window's words
    `app/RepositoriesSection.java:220-221`.
24. Preferences: a private repository; one can keep the preferences of all your knowledge bases, each on a branch
    named for its knowledge base — the window's words `app/RepositoriesSection.java:216-219`; the branch is the
    knowledge base's name — `app/DashboardApp.java:1551`, `app/RepositoryRemote.java:161`,
    `app/RepositoryRemote.java:238`.
25. Make the repository on the git host first — the refusal's advice `app/RepositoryRemote.java:153-154`.
26. Accepted address forms `https://…`, `ssh://…`, `user@host:path` — `app/RepositoryRemote.java:82-83`,
    `app/RepositoryRemote.java:143-145`.
27. *Commit and push what is there now*, ticked unless cleared, for preferences only — `app/RepositoriesSection.java:59`,
    `app/RepositoriesSection.java:95`, `app/RepositoriesSection.java:237-239`; cleared, the remote is set alone —
    `app/RepositoryRemote.java:180-182`.
28. *Check* asks the remote and changes nothing — `app/RepositoryRemote.java:117-124`, `app/RepositoryRemote.java:140-201`;
    the numbered steps or the refusal in red — `app/RepositoriesSection.java:245-255`, `app/RepositoriesSection.java:49`.
29. *Add remote and push* or *Add remote* — `app/RepositoriesSection.java:256`; offered only while the address is the
    one checked — `app/RepositoriesSection.java:261-263`.
30. Adding makes the folder a repository when it is none, sets `origin`, and pushes only what adds to the remote —
    `app/RepositoryRemote.java:231-267`, steps `app/RepositoryRemote.java:171-179`.
31. When the remote already has change sets or preferences the folder lacks, nothing is pushed or merged —
    `app/RepositoryRemote.java:179`, `app/RepositoryRemote.java:185-187`, `app/RepositoryRemote.java:195-196`,
    `app/RepositoryRemote.java:247-249`.
32. _The remote is set. Connect Komet's sync in Komet, with the same address._ — `app/RepositoriesSection.java:317-319`.
33. *Check* refuses a remote that _could not be read_ — `app/RepositoryRemote.java:152-155`; for preferences, a
    knowledge base open in Komet, which writes its preferences while it runs — `app/RepositoryRemote.java:156-159`.
34. *Commit and push* shows when the preferences have a remote and files not committed or commits not pushed —
    `app/RepositoriesSection.java:130-134`, `app/RepositoriesSection.java:175-180`.
35. It commits what is in the folder and pushes, replying e.g. _Committed 3 files and pushed._ —
    `app/RepositoryRemote.java:289-316`, `app/RepositoriesSection.java:278-282`.
36. It does nothing while the knowledge base is open in Komet — `app/RepositoryRemote.java:282-285`.
37. It never merges: when the remote has preferences from another machine that the folder lacks, nothing is pushed,
    and it says so — `app/RepositoryRemote.java:308-311`.
38. Notices cards are for the repositories of each knowledge base's newest folder — `app/Notices.java:134-139`.
39. _N files not committed in <knowledge base>, <repository>_, at risk, "Commit them, so they … can be pushed" —
    `app/Notices.java:153`, `app/Notices.java:156-160`; work at risk is `AT_RISK` — `app/Notice.java:37-44`.
40. _N commits not pushed from …_, at risk, _Until they are pushed they are only on this machine._ —
    `app/Notices.java:162-166`.
41. _N commits to pull into …_, the remote has changes the folder does not have, pull before changing the same
    things — `app/Notices.java:169-172`.
42. _Could not check … against its remote_ when the remote could not be asked, as offline —
    `app/Notices.java:173-178`, `app/RepositorySync.java:142-143`.
43. Each card says what does the work: _Komet's sync does this._ for change sets and shared data, Commit and push
    for preferences, git in its folder for any other — `app/Notices.java:188-196`.
44. An upgrade keeps a folder's change sets, preferences and repositories — the window's words
    `app/DashboardView.java:3059-3060`, `app/Notices.java:225-227`; it does not start while a repository has files
    not committed or commits not pushed — `app/StoreUpgrade.java:153-162`.
45. Removing a folder first names the work in it that is saved nowhere else — `app/UnsavedWork.java:72-103`,
    `app/DashboardView.java:3871`.
46. The command line gives the same remotes and sends preferences (`changes-remote`, `preferences-remote`,
    `preferences-send`) — `app/DashboardCommand.java:49-57`, `app/DashboardCommand.java:124-140`,
    `app/DashboardCommand.java:432-456`.

## Left out

- The folder names `localChangeSets`, `instanceChangeSets`, `fileChangeSets` and `ephemeralChangeSets` (README;
  `app/StoreUpgrade.java:64`, `app/StoreUpgrade.java:85`): the window never shows them; the topic names those
  change sets by what they are.
- The window's other replies and refusals: _It already has a remote._, _There are no preferences in it yet. Open
  the knowledge base in Komet once first._, the step _Commit and push nothing now, as you chose…_, _Asking git …_,
  the push-failure message, _Pushed._, _Nothing has changed since the last push._, *Close* on the box, and that
  changing the tick asks for another check (`app/RepositoriesSection.java:96-102`): cut for length; the steps the
  Check lists say them on screen.
- The `README.md` committed and pushed when neither side has anything, as Komet does when it connects
  (`app/RepositoryRemote.java:190-191`, `app/RepositoryRemote.java:250-260`): cut for length; Check lists it.
- That Komet keeps its own record of the address and login it syncs with (README): the topic gives the window's
  instruction to connect Komet's sync in Komet instead.
- That the Dashboard's commits of preferences and of the README name the person in the file of authors (README,
  `app/DashboardApp.java:1559`, `app/DashboardApp.java:1581`): about authors, not this topic's scope.
- Where the Dashboard looks for git (Homebrew, Command Line Tools, Xcode; Git for Windows) and
  `IKE_DASHBOARD_GIT` (`app/RepositorySync.java:334-402`): internal; the topic says only that git must be installed.
- How many levels deep repositories are looked for (`app/RepositorySync.java:56`): internal.
- The "checked <time>" and "from <time>. The latest check failed." lines under the pull and could-not-check cards
  (`app/DashboardView.java:2142-2147`), Dismiss and *Show*, and the order and colours of cards: the
  `dashboard-notices` topic's.
- Upgrade, Reinstall, setting refused change sets aside, and Move to Trash's wording: the
  `dashboard-knowledge-base-copies` topic's.
- The commands themselves: the `dashboard-command-line` topic's.
- Protobufs (change-set zips that Komet loads into a store) shown under *Protobufs*: the `dashboard-knowledge-bases`
  topic's.
- Design (`dev-ike-dashboard`), not built on main: "The store's card shows the most urgent of them" (no sync state in
  the knowledge-base list; `sync` is read only for the detail and Notices, `app/DashboardView.java:916-918`,
  `app/DashboardView.java:3070`, `app/DashboardView.java:1415`); a behind card that says "from whom" the incoming
  commits are (the card gives only the count and when it was checked, `app/Notices.java:169-172`); "Both use the
  credentials Komet uses for that repository" (the Dashboard runs git with prompts off and no credentials of its own,
  `app/RepositorySync.java:441-452`); authored notices: not this topic's, and not built.
- Design rationale (decisions 14, 16, 20, 21; why preferences are personal; why local data is in no repository):
  rationale.

## Not checked

- None. Claim 7 (the branch `shared`, same remote as the change sets) rests on a comment in the Dashboard's code
  that describes Komet's sync, not on code the Dashboard runs; the Repositories line shows the branch as Komet left it.

## Figures

### dashboard-change-sets-repositories

- **State:** *Knowledge Bases* view; choose _pizza-kb_ (or a made-up knowledge base, never a licensed one) whose
  newest folder has `changeSets` as a repository with a remote, `sharedChangeSets` as a repository, and a
  `preferences` folder that is no repository yet. Wait for the check after start or *↻* so the lines are drawn.
- **Take:** the detail pane, from the bold _Folder_ line (`app/DashboardView.java:3115-3116`) down to the last line
  under the bold *Repositories* heading (`app/DashboardView.java:3072-3073`), including the *Add remote…* button
  under _Preferences · not a git repository yet_.
- **Caption:** The repositories inside a knowledge base's newest folder.
- **Alt text:** The detail of pizza-kb in the IKE Dashboard, with a Repositories heading and three lines: Change sets,
  branch main, everything committed, has a remote; Shared data, branch shared, everything committed, has a remote;
  Preferences, not a git repository yet, with an Add remote button below it.

### dashboard-change-sets-add-remote

- **State:** as above; choose *Add remote…* under _Preferences_, type a `file://` address of an empty bare
  repository in a neutral folder (for example `file:///Users/Shared/example-preferences.git`, no person's name in
  it), leave *Commit and push what is there now* ticked, and choose *Check*. The knowledge base must not be open in
  Komet.
- **Take:** the white box (`app/RepositoriesSection.java:266-267`): its grey text, the address field with *Check*
  and *Close*, the tick box, the numbered steps and the *Add remote and push* button.
- **Caption:** Checking a remote for your preferences before adding it.
- **Alt text:** The Add remote box for a knowledge base's preferences: a note that preferences are yours alone and
  belong in a private repository, an address field with Check and Close buttons, a ticked box labelled Commit and
  push what is there now, four numbered steps saying what adding the remote will do, and an Add remote and push
  button.

### dashboard-change-sets-notice

- **State:** _pizza-kb_'s newest folder with a file not committed in `preferences` and a commit not pushed in
  `changeSets`; open *Notices*.
- **Take:** the two cards on their pale red background (`app/DashboardView.java:2127-2131`), with their titles, the
  line under each, their *Show* button (`app/NoticeAction.java:126-129`) and their *Dismiss* link
  (`app/DashboardView.java:2191`).
- **Caption:** Notices about work in a knowledge base's repositories that is saved nowhere else.
- **Alt text:** Two cards on the Notices screen, on a pale red background: 1 file not committed in pizza-kb,
  preferences, and 1 commit not pushed from pizza-kb, change sets, each with a line saying what to do and who does
  it, a Show button and a Dismiss link.
