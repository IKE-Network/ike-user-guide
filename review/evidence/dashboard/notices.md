# Evidence: dashboard-notices (Notices)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/dashboard/notices.adoc`.
Code read on `main` of `ike-dashboard` (HEAD 7ce3d00; the uncommitted changes in the working tree
touch only the Help menu and do not bear on this topic).
Every path below is relative to `~/ike-dev`.
After its first full mention, `.../` stands for
`ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/`.

## Checked

1. Notices is the first screen: the view starts showing it and its segment selected.
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardView.java:255`,
   `.../DashboardView.java:331`, `.../DashboardView.java:436`;
   class comment `.../DashboardView.java:109-111`.
2. One card per finding of the checks, each with its action.
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/Notices.java:35-39`,
   `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/Notice.java:22-34`,
   `.../DashboardView.java:2120-2217`.
3. *Notices* is at the right of the switch at the top of the window (order Knowledge Bases, Projects,
   Komet, Service, Notices; Notices styled `right-pill`; the bar is the view's top).
   `.../DashboardView.java:223`, `.../DashboardView.java:327`, `.../DashboardView.java:349`,
   `.../DashboardView.java:356-359`.
4. The switch counts the cards and those at risk, as `Notices  ·  3  (1 at risk)`.
   `.../DashboardView.java:1422-1424`.
5. The switch's words are red while a card is at risk (`PROBLEM`, `#c62828`), orange otherwise.
   `.../DashboardView.java:131-132`, `.../DashboardView.java:1425`.
6. With no cards the screen says _Nothing needs your attention._ (the other empty text, for no
   knowledge bases, is left out of the topic).
   `.../DashboardView.java:1443-1446`.
7. Work at risk first, then what can be done, then news; within each, by title (case ignored).
   `.../Notice.java:36-44`, `.../Notices.java:146-149`.
8. Card colours: at risk `#fdecea` (pale red), action `#fff3e0` (pale orange), news `#eef3f8` (pale
   blue). The colour words are the topic's reading of those values.
   `.../DashboardView.java:2127-2131`.
9. A card about a network fact ends with _checked yyyy-MM-dd HH:mm_, or _from <time>. The latest check
   failed._ when the latest check failed.
   `.../DashboardView.java:117-118`, `.../DashboardView.java:2142-2147`.
10. When a check fails, what the last check found is kept and shown: newer-build statuses, the catalog,
    and a repository's last good check time.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardApp.java:633-639`,
    `.../DashboardApp.java:654-661`, `.../DashboardApp.java:568-570`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/RepositorySync.java:262-264`.
11. The repository cards are about the newest folder Komet opens of each knowledge base (members are
    newest first).
    `.../Notices.java:134-139`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnowledgeBaseFamily.java:35`,
    `.../KnowledgeBaseFamily.java:72-74`, `.../DashboardApp.java:581-586`.
12. A repository is named _change sets_, _shared data_, _preferences_ (or _the store_, or its path).
    `.../RepositorySync.java:205-215`.
13. Title _<n> files not committed in <knowledge base>, <repository>_, at risk.
    `.../Notices.java:153`, `.../Notices.java:156-160`, `.../Notices.java:393-395`.
14. Title _<n> commits not pushed from <knowledge base>, <repository>_, at risk; "only on this machine"
    until pushed.
    `.../Notices.java:162-166`.
15. The line under a repository card says what syncs it: _Komet's sync does this._ for change sets and
    shared data, Commit and push for preferences, git for any other.
    `.../Notices.java:184-196`.
16. Title _<n> commits to pull into <knowledge base>, <repository>_, an action card; "Pull them before
    you change the same things."
    `.../Notices.java:168-172`.
17. Title _No installed Komet opens <knowledge base>_; its action is *Install Komet <version>* when the
    newest Komet found opens it, else Show.
    `.../Notices.java:198-210`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NoticeAction.java:94-99`.
18. Title _A newer version of <knowledge base> is on Nexus_; *Upgrade* keeps change sets, preferences
    and repositories; when no Komet here can check an upgrade, *Install a new copy* puts the new version
    in a new folder and leaves yours as it is.
    `.../Notices.java:212-235`, `.../NoticeAction.java:53-58`, `.../NoticeAction.java:82-87`.
19. Titles _Komet <version> is available_ and _No Komet is installed_; *Install Komet <version>*
    installs it "next to the Komets you have".
    `.../Notices.java:237-245`, `.../NoticeAction.java:94-99`.
20. Title _New on Nexus: <name>_: a knowledge base that appears on Nexus after the Dashboard's first
    look, with no copy here; it stays until downloaded or dismissed.
    `.../Notices.java:306-312`, `.../Notices.java:347`, `.../Notices.java:357-364`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/KnownKnowledgeBases.java:24-35`.
21. Title _A version of <name> that the dashboard can manage is on Nexus_, when you have a copy the
    Dashboard cannot manage. Both cards offer *Download*.
    `.../Notices.java:346`, `.../Notices.java:358-363`, `.../NoticeAction.java:38-43`,
    `.../DashboardView.java:2367`.
22. Title _IKE Dashboard <version> is available_; *Update and restart* installs the new version and
    starts it; "Komets that are running keep running."
    `.../Notices.java:259-269`, `.../NoticeAction.java:106-111`.
23. Title _Move the IKE Dashboard into your Applications folder_, on a Mac only, for a Dashboard opened
    straight from its download, which cannot update itself; *Move and restart* moves it and restarts it.
    `.../Notices.java:250-257`, `.../NoticeAction.java:113-119`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/SelfUpdate.java:309-314`.
24. Title _Could not check <knowledge base>, <repository> against its remote_, news; the line under it
    says why.
    `.../Notices.java:173-178`.
25. Title _<n> <collection> knowledge bases not downloaded_, news, for a collection the Dashboard
    tracks, chosen under *Collections* in the Nexus window; _SOLOR_ is tracked unless changed.
    `.../Notices.java:366-373`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NexusBrowser.java:91`,
    `.../NexusBrowser.java:110-111`, `.../NexusBrowser.java:247-268`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardSettings.java:50`,
    `.../DashboardSettings.java:120`.
26. Title _<n> more knowledge bases on Nexus_, news, for the others not in `~/Solor`.
    `.../Notices.java:374-379`.
27. Title _<n> trial copies are older than two weeks_, news, with the space they take.
    `.../Notices.java:279-293`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/TrialCopy.java:54-57`,
    `.../TrialCopy.java:108-110`.
28. The collection and more-knowledge-bases cards offer *Browse Nexus*; the trial copies card offers
    *Show the list*.
    `.../Notices.java:372`, `.../Notices.java:378`, `.../Notices.java:292`,
    `.../NoticeAction.java:139-162`.
29. Upgrade, Browse Nexus and Show the list open under the card's words; one card is open at a time.
    `.../DashboardView.java:156-161`, `.../DashboardView.java:2113-2134`,
    `.../DashboardView.java:2353-2357`, `.../DashboardView.java:2365-2393`.
30. Upgrade's question: _Upgrade <knowledge base> to the latest version?_, what the upgrade does, then
    *Cancel* and *Upgrade*.
    `.../DashboardView.java:2307-2316`, `.../DashboardView.java:2327-2351`,
    `.../DashboardView.java:3412-3437`.
31. Browse Nexus shows the Nexus window's list in the card, where a knowledge base is downloaded or
    dismissed.
    `.../DashboardView.java:2206-2211`, `.../DashboardView.java:2384-2391`,
    `.../NexusBrowser.java:90`, `.../NexusBrowser.java:173`.
32. Show the list lists the old trial copies with what each is for and its size; chosen ones go with
    *Move to Trash…* (*Move to Recycle Bin…* on Windows).
    `.../DashboardView.java:2231-2279`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/Finder.java:57-64`.
33. After Browse Nexus and Show the list open, the card's button reads *Close*.
    `.../DashboardView.java:2163-2164`, `.../DashboardView.java:2168-2174`.
34. The other actions start at once (no question is asked): download, install a new copy, install
    Komet, update or move the Dashboard, Show.
    `.../DashboardView.java:2365-2383`, `.../DashboardApp.java:712`, `.../DashboardApp.java:1071-1075`,
    `.../DashboardApp.java:1127-1132`, `.../DashboardApp.java:1166-1174`.
35. While a download, an upgrade or an update runs, the button reads _Downloading …_, _Upgrading …_ or
    _Updating …_ and is disabled.
    `.../DashboardView.java:2153-2165`.
36. *Show* is on a card about one knowledge base and opens it in the Knowledge Bases view; on a card whose
    action is Show, it is the card's button.
    `.../DashboardView.java:2181-2190`, `.../DashboardView.java:2382`, `.../DashboardView.java:2726-2729`,
    `.../DashboardView.java:379-388`, `.../NoticeAction.java:121-131`.
37. *Dismiss* is on every card and removes it; the dismissal is kept on this computer.
    `.../DashboardView.java:2191-2200`,
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/NoticeDismissals.java:21-27`,
    `.../NoticeDismissals.java:55-57`, `.../DashboardApp.java:282-285`, `.../Notices.java:146-147`.
38. A dismissed card comes back when what it says changes: its id names the version or the count.
    `.../NoticeDismissals.java:22-26`, `.../Notices.java:157`, `.../Notices.java:163`,
    `.../Notices.java:222-223`, `.../Notices.java:286-287`.
39. A dismissed _New on Nexus_ card stays dismissed however often the knowledge base is published, and
    it is left out of the counts.
    `.../Notices.java:295-304`, `.../Notices.java:307-312`, `.../Notices.java:340-342`.
40. *Undo Dismiss* in the Nexus window brings it back.
    `.../NexusBrowser.java:63-66`, `.../NexusBrowser.java:84`, `.../NexusBrowser.java:291-296`,
    `.../DashboardView.java:369-372`, `.../NoticeDismissals.java:64-66`.
41. The checks run at start and every hour while the Dashboard runs.
    `.../DashboardApp.java:74-78`, `.../DashboardApp.java:310-314`.
42. Each time it reads `~/Solor` and the Komets installed, then asks Nexus and the remotes.
    `.../DashboardApp.java:489-560`.
43. The *↻* button, at the top right of every view, with accessible text and tooltip _Refresh_, does the
    same at once.
    `.../DashboardView.java:146`, `.../DashboardView.java:352-357`, `.../DashboardView.java:2772-2773`,
    `.../DashboardApp.java:243`.
44. `~/Solor` is read again after a change the Dashboard makes there (for example a download).
    `.../DashboardApp.java:731-735`, `.../DashboardApp.java:884-886`.
45. When the network cannot be reached, the cards keep what the last check found.
    `.../DashboardApp.java:615-661`, `.../DashboardApp.java:568-570`, `.../Notice.java:46-54`.
46. Repositories are checked only when git is found on this computer.
    `.../DashboardApp.java:111`, `.../DashboardApp.java:577-580`.
47. The `notices` command prints the same cards.
    `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/DashboardCommand.java:41`,
    `.../DashboardCommand.java:101`, `.../DashboardCommand.java:346-356`.

## Left out

- **Reinstall inside a card** (README, "Upgrade and Reinstall show their question there"): the view can
  ask a Reinstall question inside a card (`.../DashboardView.java:2317-2322`), but no notice offers
  Reinstall (`.../Notices.java` never builds `NoticeAction.Reinstall`), so no reader can reach it from
  Notices. Reinstall is the copies topic's.
- **Authored notices** (design decision 14: Markdown files in a notices repository, a notices zip on
  Nexus, front matter, `open-url` and other verbs, Zulip announcements): not built on main; no code
  reads such notices.
- **Snoozing a notice** (design decision 14): not built.
- **A store open elsewhere as work at risk** (design decision 14): not built.
- **Who the incoming commits are from and how recent they are** (design decision 14): not built; the
  card gives a count only.
- **A `changes` descriptor field in a newer-version card, ordering by the usage journal** (design,
  "Later"): plans.
- **Notices written into a store for Komet's landing page** (design decision 15, `.ike-notices.json`):
  not built.
- **New on Nexus only in a knowledge base's first 14 days** (design, collections decision): superseded
  on main by the record of known knowledge bases (`.../KnownKnowledgeBases.java:24-35`).
- **The change-set format notice** (design decision 14 table): withdrawn by decision 20, not in the code.
- **Built, left out for length or because another topic covers it:** the empty text _No knowledge bases
  downloaded. Get one from Nexus to begin._; the foot line _Nexus checked …_ / _Could not reach Nexus.
  This is what it listed at …_ / _Nexus not checked yet_ (`.../DashboardView.java:1450-1453`); the
  details under each card (for example _It needs Komet … or later._, _Published …_, _It has not been
  checked successfully yet, so it may be behind._); the title _Commits to pull into …_ when the count is
  unknown; the Nexus window giving up its list to the card (`.../DashboardView.java:2384-2388`); the
  trial-copies table's other columns, its hint, its right-click menu (_Show in Finder_, _Show its
  knowledge base_) and its refusal of folders Komet has open (copies topic); the refusal of an upgrade
  while Komet has the folder open and _Upgrading needs Komet 26.1107.1831 or later_ (copies topic); the
  *Show* link beside _N newer versions on Nexus_ in the Knowledge Bases view (knowledge-bases topic);
  how the Dashboard updates and moves itself (internal, and README "Self-update"); the Running list read
  every five seconds and release notes asked at most every ten minutes (Komet versions topic); the
  card's dashboard text that names where the new version goes.
- **Internals:** notice ids, the preferences nodes for dismissals and known knowledge bases, the checks
  thread, `git ls-remote` and fetch, the descriptor search.

## Not checked

None. Every claim the topic makes was confirmed in the code above. The example values in titles
(_pizza-kb_, _Komet 26.1213.0900_, the counts, _2026-12-13 09:30_) are made up for the examples; the
title patterns are the code's.

## Figures

### dashboard-notices-screen

- **State:** start the Dashboard on a machine with _pizza-kb_ and _ike-starter-set_ in `~/Solor`.
  Have an older version of _ike-starter-set_, so its _A newer version … is on Nexus_ card shows (orange);
  one changed file in _pizza-kb_'s change sets, so _1 file not committed in …, change sets_ shows
  (pale red); and one news card (pale blue), such as _1 trial copy is older than two weeks_ or
  _<n> more knowledge bases on Nexus_. Before taking it, **no licensed knowledge base may show**:
  uncheck any collection whose card would name one under *Collections* in the Nexus window, and dismiss
  any _New on Nexus_ card or collection card that names one. Choose *Notices*.
- **Take:** the whole window, showing the switch with its count (for example _Notices · 3 (1 at risk)_)
  and the three groups of cards.
- **Caption:** The Notices screen: work at risk first, then what you can do, then news.
- **Alt text:** The IKE Dashboard window on its Notices screen. The switch at the top reads Notices with
  a count of cards. Below the heading Notices, a pale red card says a file is not committed in a
  knowledge base's change sets, with Show and Dismiss; a pale orange card says a newer version of
  ike-starter-set is on Nexus, with Upgrade, Show and Dismiss; a pale blue card gives news, with its
  action and Dismiss.

### dashboard-notices-upgrade-question

- **State:** as above, with a Komet of version 26.1107.1831 or later installed, so the newer-version
  card offers *Upgrade*. No Komet may have that folder open. Choose *Upgrade* on the card for
  _ike-starter-set_.
- **Take:** that card only, with the question open under it: the box with id `notice-question`, its
  header, its numbered steps, and the buttons `notice-question-cancel` (*Cancel*) and
  `notice-question-confirm` (*Upgrade*).
- **Caption:** An upgrade asks its question inside its card.
- **Alt text:** A pale orange card titled A newer version of ike-starter-set is on Nexus. Under it, the
  question Upgrade ike-starter-set to the latest version?, four numbered steps that say the latest
  version downloads into a new folder, your change sets, preferences and repositories move into it,
  Komet checks that every change set loads, and the old version goes to the Trash, then the buttons
  Cancel and Upgrade.
