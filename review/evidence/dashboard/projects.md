# Evidence for `dashboard-projects` (Projects that build knowledge bases)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/dashboard/projects.adoc`.
Sources read: `ike-dashboard/README.md` ("New knowledge base", with the remote and working-set paragraphs), the design topic
`ike-lab-documents/topics/src/docs/asciidoc/network.ike.lab/dev/ike-dashboard.adoc` (decision 21, lines 3437-3856), and the
house-style topics `komet/getting-started.adoc` and `komet/stamped-document.adoc`. No other topic of this book was in the
`dashboard/` folder while this was drafted, so cross-references use the titles given with the request.
Code read on `main` of `ike-dashboard` at `7ce3d00` (2026-12-12). The working tree has uncommitted edits to
`DashboardApp.java` that touch only the Help menu's getting-started page, nothing this topic describes.
The goal that adds a remote was read in `ike-tooling` on `main`. No sibling working set was read.

Below, `app/` stands for `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/`.

## Checked

1. A project is a folder with a `pom.xml` at its root; the projects folder is scanned for them.
   `app/KnowledgeBaseProjectFolder.java:122-124` (`isProject`), `:133-143` (`scan`).
2. Projects are kept in `~/knowledge-bases` (the `projects` preference) and the knowledge bases Komet opens in `~/Solor`.
   `app/DashboardSettings.java:114,121`; the command line says the same: `app/DashboardCommand.java:48`.
3. *Projects* is one of the views at the top of the window; choosing it fills the window with the projects.
   `app/DashboardView.java:166` (label "Projects"), `:349` (the view bar), `:339-340`, `:1134-1144`, `:2951-2953`.
4. The same work runs from a shell (`projects`, `kb-draft`, `kb-new`, `kb-remote-draft`, `kb-remote`, `ws-new`, `ws-add`, `ws-remove`).
   `app/DashboardCommand.java:48,58-70`.
5. The list names each project by its artifactId, the name of the knowledge base it builds (the two share a name).
   `app/ProjectsPane.java:832`; `app/KnowledgeBaseProjectFolder.java:166`; shared name: `app/KnowledgeBaseProject.java:298-302`.
6. A working set's tile shows _W_ (a project's _P_), and its members are listed beneath it, indented.
   `app/ProjectsPane.java:223-229`, `:809-819` (letter at `:811`), `:839-841`.
7. The mark at the right of a line: _building_, _failed_, _not committed_, _no remote_.
   `app/ProjectsPane.java:850-866`, placed at `:833-838`.
8. The page shows the name, the coordinates and the folder, then *Build*, *Deploy…* and *Show in* + Finder's name.
   `app/ProjectsPane.java:478-484`, `:494-507`; `app/Finder.java:53-55` ("File Explorer" on Windows, else "Finder").
9. *Built from*: the knowledge sources in load order, each with its kind and the version it is fixed to.
   `app/ProjectsPane.java:532-540` (with "Each source stays at this version until the project is changed."); kind labels
   `app/NexusCatalog.java:181-189`; read from the POM's protobuf dependencies, versions resolved: `app/KnowledgeBaseProjectFolder.java:169-180`.
10. *Deploys to*: the server id and repository a deploy goes to.
    `app/ProjectsPane.java:541-545`; `app/KnowledgeBaseProjectFolder.java:181-184`.
11. *Working set*: _A member of_ the working set, or _On its own._
    `app/ProjectsPane.java:546-547`, `:601-635` (texts at `:606`, `:611`, `:632`).
12. *Repository*: branch, everything committed or files not committed, and no remote yet / commits not pushed / has a remote.
    `app/ProjectsPane.java:549-550`, `:771-795`.
13. *Last build*: _Built_ and a time, or _Not built yet._; the time is that of the protobuf the build wrote in `target`.
    `app/ProjectsPane.java:566-570`; `app/KnowledgeBaseProjectFolder.java:203-216`.
14. A new knowledge base needs JDK 27 or later and git; the form names what is missing and offers no draft until both are there.
    `app/KnowledgeBaseCreation.java:96`, `:132-141` (the sentences); `app/NewKnowledgeBaseForm.java:632`, `:639`, `:642-643`.
15. Maven need not be installed: the dashboard writes the Maven wrapper and runs that.
    `app/KnowledgeBaseCreation.java:40-44`, `:477-485`, `:497-514`.
16. *New knowledge base…* is below the list and opens the *New knowledge base* window.
    `app/ProjectsPane.java:69`, `:183-188`; `app/DashboardView.java:373`, `:2900-2912` (title at `:2903`).
17. *Name*: "Lower-case letters, digits and hyphens. It also names the folder."
    `app/NewKnowledgeBaseForm.java:225`; the folder follows the name: `:196-202`, `:395-399`.
18. A name used by a project, by a knowledge base in the knowledge-base folder, or on Nexus is refused, and a free one offered with *Use* and the name; for `pizza-kb` the free name is `pizza-2-kb`.
    `app/KnowledgeBaseProject.java:384-401` (`taken`), `:411-421` (`free`: the number goes before `-kb`);
    `app/NewKnowledgeBaseForm.java:620-631` (`useSuggestion` text "Use " + name at `:630`), `:183`.
19. *Kind*: *Assembly* / *Source*, with the on-screen explanations used in the topic; a source asks for *Importer* and *Release*.
    `app/KnowledgeBaseProject.java:115-117` (labels); `app/NewKnowledgeBaseForm.java:221-223`, `:229`, `:231-235`, `:596-597`;
    `app/KnowledgeBaseProject.java:532-533` ("A source needs its importer and the release it reads.").
20. *Built from* offers *Choose knowledge sources…* and *Copy inputs from KB…*.
    `app/NewKnowledgeBaseForm.java:103-104`, `:246-250`.
21. The chooser lists each protobuf on Nexus with a checkbox, its version, deploy date and size, under *Single sources* and *Whole knowledge bases*; the two cannot be combined, and checking one kind disables the other; *Use these knowledge sources* takes the checked ones.
    `app/KnowledgeSourceChooser.java:64`, `:81-92`, `:165-167`, `:200-214` (headings at `:209`), `:228-235`; window opened at `app/NewKnowledgeBaseForm.java:747-765`.
22. *Copy inputs from KB…* fills the list from the protobuf inputs another knowledge base on Nexus records.
    `app/NewKnowledgeBaseForm.java:512-535`, `:791-800`.
23. *↑* and *↓* move a source earlier or later (and *Remove* takes it out); the IKE Starter Set is always loaded first.
    `app/NewKnowledgeBaseForm.java:691-698`; "Always loaded first." at `:673-680`; chooser note "The IKE Starter Set is always included first." `app/KnowledgeSourceChooser.java:233`.
24. *Draft* shows what will be created, each knowledge source at its exact version on Nexus, and writes nothing.
    `app/NewKnowledgeBaseForm.java:294-295` (the prompt says both); runs in a temporary folder: `app/KnowledgeBaseCreation.java:477-485`.
25. *Create knowledge base* is offered only for the last draft; any change to the form clears the draft.
    `app/NewKnowledgeBaseForm.java:581-592`, `:640`, `:190`.
26. The project is made in a git repository with one commit and no remote, and the Projects view then shows it, chosen.
    On-screen text `app/NewKnowledgeBaseForm.java:285`; `app/DashboardApp.java:1511-1523`, `:527-532`; message at `app/NewKnowledgeBaseForm.java:917`.
27. *Display name*, *Group*, *Version* (default `1-SNAPSHOT`), *Collection* ("The collection dashboards list it under.").
    `app/NewKnowledgeBaseForm.java:226-228`, `:241`, `:92-93`; `app/KnowledgeBaseProject.java:57`.
28. *Size*: the sources' total and the memory the build is given; for an assembly *Rocks database* *By size* / *Always* / *Never*, built by size from 2 GiB.
    `app/NewKnowledgeBaseForm.java:106-108`, `:252-260`, `:599-612`; `app/KnowledgeBaseProject.java:240`, `:284-285`;
    the goals' own rule: `ike-tooling/ike-maven-plugin/src/main/java/network/ike/plugin/KbCreatePlan.java:51,169`.
29. *Deploys to* in the form, with *Change…* showing *Server id*, *Releases* and *Snapshots*.
    `app/NewKnowledgeBaseForm.java:111-114`, `:262-282`.
30. *Build* shows _Building_ and the name with *Cancel*, and *Maven's output*; one project builds at a time.
    `app/DashboardApp.java:1526-1538` (text at `:1531`); `app/ProjectsPane.java:578-595` ("Another project is being built. One builds at a time." at `:588`), `:571-574`.
31. A build ends with _Built._ or _The build failed_ and the reason (or ". Maven's output is below.").
    `app/ProjectsPane.java:376-385`.
32. *Deploy…* asks first: "… It is built first. Everyone who can read that repository can then download it." with *Deploy* and *Do not deploy*.
    `app/ProjectsPane.java:499-504`, `:705-725`; `deploy` phase at `app/DashboardApp.java:1529-1530`.
33. Without a remote, the page says _Its history is on this machine only._ and offers *Add remote…* under *Repository*.
    `app/ProjectsPane.java:551-565`, `:791-793`.
34. *Check* asks the remote what it has and shows what adding it will do, or why it cannot be added.
    `app/DashboardApp.java:1636-1639` ("Asking the remote what it has …"); `app/ProjectsPane.java:413-426`, `:746-754`.
35. *Add remote and push* sets the remote, has the POM name it, commits that change and pushes; it is offered only while the URL is as checked.
    `app/ProjectsPane.java:755-762`; `app/KnowledgeBaseCreation.java:548-560`;
    the goal: `ike-tooling/ike-maven-plugin/src/main/java/network/ike/plugin/KbRemotePlan.java:31-36`. Ends with "The remote is set and the project is pushed." `app/ProjectsPane.java:437`.
36. The remote is the project's, not the knowledge base's ("This is the remote of the project that builds the knowledge base, not of the knowledge base.").
    `app/ProjectsPane.java:732-733`.
37. A working set builds several projects together, in order (on-screen, with the knowledge base and its sources as the example).
    `app/ProjectsPane.java:642-644`.
38. *New working set…* below the list, a *Name* ("Names end in -ws by custom, such as solor-ws."), *Create working set*; made empty, in a folder of its own in the projects folder.
    `app/ProjectsPane.java:120`, `:175-180`, `:638-677` (text at `:642-644`, `:670`, button at `:655`); `app/DashboardApp.java:1590-1604`; `app/KnowledgeBaseCreation.java:575-588`.
39. A project is added once it builds on its own; *Add to working set* moves its folder into the working set's folder, and it still builds there.
    `app/ProjectsPane.java:644`, `:613-634`; `app/KnowledgeBaseCreation.java:603-620`.
40. *Remove from working set* moves a member's folder back to the projects folder.
    `app/ProjectsPane.java:602-607`; `app/KnowledgeBaseCreation.java:635-646`.
41. A working set's page lists *Members* in order and offers no *Deploy…*: "Deploy each member from its own page."
    `app/ProjectsPane.java:487`, `:508-511`, `:520-530`.

## Left out

- **The Service view** (`app/ServicePane.java`, `app/DashboardApp.java:1334-1463`): left out. It runs a tinkar-service build on a
  store Komet opens (choose a folder and jar, a JDK, a store and two ports, then *Start*, *Stop*, *Show log*, *Force Stop*), which
  is developer tooling and has nothing to do with the projects that build knowledge bases. A short section of about 90 words was
  drafted and checked, but it took the topic past the brief's 900 words; the projects material leaves no room for it. The view is
  always in the view bar (`app/DashboardView.java:226`, `:349`), not behind *Developer options*, and no other topic of the book
  covers it, so the book should decide where it belongs.
- README: *Build* runs `./mvnw verify`, *Deploy…* `./mvnw deploy`; the goals `kb-create-draft`, `kb-create-publish`,
  `kb-remote-draft`, `kb-remote-publish`, `ws:scaffold-init`, `ws:add`, `ws:remove`; plugin versions 284, 281 and 227; the variables
  `IKE_DASHBOARD_TOOLING_VERSION`, `IKE_DASHBOARD_PLATFORM_VERSION`, `IKE_DASHBOARD_GIT`; the POM's `<scm>` and the working set's
  `workspace.yaml` `repo:`: internals. The topic says only that the POM names the remote.
- README and design: creation ends by validating that every knowledge source resolves; the draft names a mirror of the person's
  Maven settings: goal output the dashboard only shows; cut for length.
- README: a remote that cannot be read, or that already has other commits on the branch, is refused before anything changes:
  the goal's rule; the topic says only that *Check* shows why it cannot be added.
- Design "Not done": the parent-version warning in a working set, the old folder left in `<scm>` after a move, preferences never
  pulled: not built or plans.
- Design rationale (keeping projects apart, quoted words, the choice of tabs, "layers" renamed): rationale.
- The design's example names a licensed terminology: left out by rule. The form's *Importer* prompt also names a licensed
  importer (`app/NewKnowledgeBaseForm.java:155`): not quoted.
- Host names: the remote URL prompt (`app/ProjectsPane.java:181`) names a git host, and the default deploy repositories
  (`app/KnowledgeBaseProject.java:63-66`) and the *Deploys to* lines show Nexus's address: not given. The default server id
  `ike-restricted` is also left out, for length.
- Cut for length: *Importer options*, *Komet edits* (`app/NewKnowledgeBaseForm.java:237-239`), *Display name*'s "From the name",
  the working set's *Group*, *Remove* on a source row, the chooser's search, notes and "Built from"/"Contains" lines, the form's
  *Cancel* and its *New knowledge base* (start over) button, the size line's wording, the *Collection* line on a project's page,
  _This project builds no knowledge base…_ (`app/ProjectsPane.java:488-489`), the empty list's texts (`:161`, `:470-473`),
  _No members yet…_ (`:527-529`), *Refresh* rereading the projects folder (`app/DashboardApp.java:490`, `:507-526`), the Maven
  log kept per run (`app/DashboardApp.java:1675-1678`), and the dashboard's footer messages.
- Knowledge bases in `~/Solor` and the Nexus window: `dashboard-knowledge-bases`. Change-set and preferences remotes:
  `dashboard-change-sets`. The command line: `dashboard-command-line`.

Nothing the README or the design describes for the Projects view, the New knowledge base form, remotes or working sets was found
not built on main; the design's own "Not done" list is the only unbuilt part.

## Not checked

- The titles of the cross-referenced topics `dashboard-knowledge-bases`, `dashboard-change-sets` and `dashboard-command-line`:
  those topics were not yet in the folder, so the working titles given with the request are used.
- Claim 35's commit and push are done by `ike-maven-plugin` 281, which the dashboard runs (`app/KnowledgeBaseCreation.java:78`);
  the goal was read on `ike-tooling` `main`, a later version, whose plan describes the same steps.

## Figures

No licensed knowledge base may show. Use a projects folder that contains only the projects made below: point the `projects`
preference of the dashboard (`app/DashboardPreferences.java:92`) at a scratch folder, or use an account whose
`~/knowledge-bases` contains nothing else. The *Deploys to* lines show the deploy repository's address; blur it if the book's
host-name rule is read to cover pictures.

### dashboard-projects-view

- Set up: with the *New knowledge base* form, create `my-kb`, an assembly built from one non-licensed source (for example a
  pizza protobuf, or the IKE Starter Set alone). Choose *Build* once, so *Last build* shows a time. Leave it with no remote.
  Choose *Projects* at the top of the window and choose `my-kb` in the list (`#project-list`).
- Take: the whole dashboard window.
- Caption: The *Projects* view: your projects at the left, the chosen one's page at the right.
- Alt text: The IKE Dashboard with Projects chosen at the top. At the left, a list with the project my-kb marked no remote. At
  the right, my-kb's name, coordinates and folder, the Build, Deploy… and Show in Finder buttons, and the Built from, Deploys to,
  Working set, Repository and Last build sections.

### dashboard-projects-new-knowledge-base

- Set up: choose *New knowledge base…*; type the name `demo-kb`, keep *Assembly*, choose one non-licensed source with
  *Choose knowledge sources…* (search for it so no licensed protobuf is listed while choosing), and choose *Draft*. Wait until
  the message reads _The draft shows what will be created in_ and the folder.
- Take: the whole *New knowledge base* window (760 by 780), scrolled so *Built from*, *Size* and the *Draft* area show.
- Caption: A new knowledge base after *Draft*: each source at its exact version, ready for *Create knowledge base*.
- Alt text: The New knowledge base window with the name demo-kb, the kind Assembly, the IKE Starter Set and one more source under
  Built from, the sizes, and the draft text at the foot, with the Draft and Create knowledge base buttons.

### dashboard-projects-working-set

- Set up: choose *New working set…*, name it `my-ws`, choose *Create working set*. Choose `my-kb` (built once, above) and
  *Add to working set* with `my-ws`. Choose `my-ws` in the list.
- Take: the whole dashboard window, showing `my-ws` with its _W_ tile and `my-kb` indented beneath it, and the working set's
  page with _A working set. It builds its members together, in the order listed._, *Build* and *Show in Finder*, and *Members*.
- Caption: A working set and its member: the working set is built, and each member is deployed from its own page.
- Alt text: The Projects view with my-ws chosen. The list shows my-ws with a W tile and my-kb indented beneath it. The page
  shows my-ws, the line A working set. It builds its members together, in the order listed., the Build and Show in Finder buttons,
  and the Members list with 1. my-kb.
