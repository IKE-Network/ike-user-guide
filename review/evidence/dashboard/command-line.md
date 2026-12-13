# Evidence: dashboard-command-line (The ike-dashboard command)

Topic: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/dashboard/command-line.adoc`.
Code read on `main` of `ike-dashboard`. All paths are relative to `~/ike-dev`.
`APP` below stands for `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app`
(so `APP/WindowCommands.java` is `ike-dashboard/ike-dashboard-app/src/main/java/network/ike/dashboard/app/WindowCommands.java`).

Word count: 887 words of prose; 951 counting the command syntax in the list terms and the example block.

## Checked

### The program and where it is

1. `ike-dashboard` is a second program of the installed dashboard, beside the one that opens the window: `ike-dashboard/ike-dashboard-app/pom.xml:218-221` (`--add-launcher ike-dashboard=…command-<os>.properties`); `ike-dashboard/ike-dashboard-app/src/main/jpackage/command-mac.properties:1-5`; `APP/DashboardCommandLine.java:21-25`.
2. It runs the window's actions and more (the commands of `DashboardCommand`): `APP/DashboardCommandLine.java:64-68`; `APP/DashboardCommand.java:94-174`.
3. On a Mac it is inside the application, `IKE Dashboard.app/Contents/MacOS/ike-dashboard`: `APP/SelfUpdate.java:249` (`<bundle>/Contents/MacOS/<launcher>`), `APP/SelfUpdate.java:73`.
4. The installer puts the application in `/Applications`: `ike-dashboard/ike-dashboard-app/src/main/jpackage-resources/mac/postinstall:5-7`.
5. It may be under `~/Applications` instead (an update or a move goes there when `/Applications` cannot be written, or when it ran translocated): `APP/SelfUpdate.java:50-53`, `APP/SelfUpdate.java:308-321`.
6. On Windows it is `ike-dashboard.exe` in `%LOCALAPPDATA%\IKE Dashboard`: the image folder `IKE Dashboard` under `%LOCALAPPDATA%`, `APP/SelfUpdate.java:55-56`, `APP/SelfUpdate.java:76`; launchers sit at the image folder's top as `<launcher>.exe`, `APP/SelfUpdate.java:249`.
7. On Windows it is a console program with no Start menu entry, so it is run from a command prompt: `ike-dashboard/ike-dashboard-app/src/main/jpackage/command-windows.properties:6-10`.
8. With no command it runs `list`: `APP/DashboardCommand.java:97`; `APP/DashboardCommandLine.java:65`.

### How a command answers

9. Status 0 when the command did what it was asked: `APP/DashboardCommandLine.java:61-70`.
10. Status 1 when refused or not written as it must be, with its reason alone (no stack trace): `APP/DashboardCommandLine.java:27-29`, `33-34`, `71-75`.
11. Status 2 with a stack trace for a failure nobody foresaw: `APP/DashboardCommandLine.java:28-29`, `36-37`, `76-79`.
12. A command asks nothing; where the window asks, the command refuses and the refusal names the answering word: `APP/WindowCommands.java:74-77`.
13. `memory=full` / `memory=less` for `open`, when the knowledge base does not fit in the free memory; full = what it needs, less = the most that fits: `APP/WindowCommands.java:146-159`, `493-510`.
14. `unsaved=trash` for `trash`, for work saved nowhere else: `APP/WindowCommands.java:555-578`.
15. `unopenable=accept` for `komet-trash`, when no installed Komet could open some knowledge base afterwards: `APP/WindowCommands.java:616-622`.
16. `for=none` for `quit`, for a Komet started with no words for what it is for, which may be a person's own: `APP/WindowCommands.java:695-697`, `718-722`.
17. `signal=terminate` for `quit`, for a Komet still running after the wait: `APP/WindowCommands.java:698-701`, `727-731`; `APP/KometQuit.java:232-240`.

### The window's actions

18. A folder is named by its name in `~/Solor` or its path there; no other folder is acted on: `APP/WindowCommands.java:79-81`, `755-762`; `~/Solor` is the default knowledge-base folder, `APP/DashboardSettings.java:114`.
19. `copy <folder> <new-name> [for=…] [by=person|assistant]`: `APP/WindowCommands.java:91`.
20. `copy` copies the folder beside itself with its change sets, preferences and repositories: `APP/WindowCommands.java:330`, `354-356`; the window's *Copy to a new folder…*: `APP/DashboardView.java:3759`.
21. `for=` is at most 80 characters: `APP/RunningKomets.java:65`, `290-297`; on `copy` it makes a trial copy: `APP/WindowCommands.java:336-345`.
22. `by=assistant` records the assistant as the maker: `APP/WindowCommands.java:341-345`, `360-366`; `APP/TrialCopy.java:212`.
23. `open <folder> [komet=…] [assistant=yes|no] [memory=full|less] [for=…] [driver]`: `APP/WindowCommands.java:93`, `460-465`.
24. `open` uses the Komet the folder is set to, else the latest: `APP/WindowCommands.java:516-536`; `APP/LauncherChoice.java:94-112`.
25. With or without the assistant, as the folder is set, unless `assistant=` says: `APP/WindowCommands.java:488-490`, `545-551`.
26. `komet=` and `assistant=` are used once and not kept (the launch reads the choices and writes none): `APP/WindowCommands.java:48-52` (doc), `459-511`.
27. `for=` says what the Komet is started for: `APP/WindowCommands.java:466`, `435-437`.
28. `driver` starts Komet with its UI driver and the reply gives the port: `APP/WindowCommands.java:423`, `438-446`; developer option in the window: `APP/DashboardView.java:678`.
29. The reply gives Komet's log, and its process except for a Komet started by its Windows launcher: `APP/WindowCommands.java:430-434`; `APP/KometLauncher.java:157-159`, `313-315`.
30. `open` refuses a folder a Komet has open: `APP/WindowCommands.java:474-482`.
31. `trash <folder> … [unsaved=trash]` moves folders to the Trash, as *Move to Trash…*: `APP/WindowCommands.java:95`, `554-584`; `APP/DashboardView.java:3779`.
32. `trash` refuses a folder a Komet has open: `APP/WindowCommands.java:566-570`.
33. `komet-trash <version> … [unopenable=accept]` moves installed Komets to the Trash and refuses a running one: `APP/WindowCommands.java:97`, `587-626`.
34. Knowledge bases set to open in a removed Komet then open in the latest: `APP/WindowCommands.java:623-631`; `APP/LauncherChoice.java:104-111`.
35. `komet-install-folder <folder> [version=…]` installs a Komet built on this computer from its folder or the working set that built it, as *Install from a folder…*: `APP/WindowCommands.java:99`, `645-662`; `APP/KometInstaller.java:213-232`; `APP/DashboardView.java:1719`.
36. Listed as _built on this computer_: `APP/KometInstallation.java:40`; it opens a knowledge base only when chosen in the Open row or with `komet=`: `APP/WindowCommands.java:660-661`, `537-542`; `APP/LauncherChoice.java:87-112`; the *Open* button: `APP/DashboardView.java:1828`.
37. `running` lists the Komets running on this computer, whoever started them, as the *Running* list does: `APP/WindowCommands.java:62-65`, `664-674`; `APP/RunningKomets.java:179-189`, `245-270`; the list: `APP/DashboardView.java:242`.
38. `quit <process> [for=none] [signal=terminate] [threads=komet|dashboard|both|none]` asks the Komet to quit as its own Quit does: `APP/WindowCommands.java:103`, `679-741`; `APP/KometQuit.java:304-308`.
39. `quit` waits 30 seconds: `APP/KometQuit.java:55-56`, `111-114`, `177-182`.
40. `threads=` goes with `signal=terminate` and first writes what Komet's threads are doing to a file: `APP/WindowCommands.java:702-706`, `733-734`; `APP/KometThreads.java:119-127`; `APP/KometQuit.java:221-224`.
41. Windows: the Trash is the Recycle Bin: `APP/Finder.java:57-64`.
42. Windows: `running` may leave out a Komet the dashboard installed: `APP/RunningKomets.java:192-199`.
43. Windows: `quit` refuses and says to quit the Komet in its own window (the request goes through macOS only; no terminate signal there): `APP/KometQuit.java:111-114`, `155-158`, `194-202`, `232-236`, `263-265`; `APP/WindowCommands.java:727-731`.

### Looking

44. `list`: knowledge bases in `~/Solor` with kind, size, the Komet that opens each, other copies; `*` marks the window's bold row: `APP/DashboardCommand.java:228-260`, `360-367`.
45. `check`: the same with the newer-version check against Nexus: `APP/DashboardCommand.java:100`, `234`, `241-245`.
46. `notices`: the notices with the window's checks, each with its action, changing nothing the window shows: `APP/DashboardCommand.java:101`, `291-358` (line 341 for "changes nothing").
47. `komets`: the installed Komet versions with their folders: `APP/DashboardCommand.java:369-377`.
48. `authors`: the person Komet is started as, then the assistant, from `~/.ike/authors.properties`: `APP/DashboardCommand.java:71-72`, `186-199`.

### Knowledge bases and projects

49. These do what the Projects tab does, in `~/knowledge-bases`: `APP/DashboardCommand.java:458`, `515`, `538`, `561-564`; `APP/DashboardView.java:166`; default folder `APP/DashboardSettings.java:121`.
50. All but `projects` need JDK 27 or later and git: `APP/DashboardCommand.java:460-463`, `523-526`, `584-587`; `APP/KnowledgeBaseCreation.java:96`, `135`, `138`.
51. `projects`: knowledge sources, members, git state: `APP/DashboardCommand.java:539-559`.
52. `kb-draft` shows what `kb-new` would create and writes nothing; `kb-new` creates it in a local git repository: `APP/DashboardCommand.java:64-70`, `148-154`, `565-595`.
53. `knowledgeSources=` in load order, comma-separated; `folder=` overrides `~/knowledge-bases/<name>`: `APP/DashboardCommand.java:65-67`, `150`; `APP/KnowledgeBaseProject.java:45`, `434-451`.
54. A name already used is refused with a free one offered: `APP/DashboardCommand.java:69-70`, `578-583` (and `478-482` for `ws-new`).
55. `kb-remote-draft` says what `kb-remote` would do; `kb-remote` gives the remote, commits the change and pushes: `APP/DashboardCommand.java:61-63`, `142-147`, `516-536`.
56. `ws-new <name> [groupId]` makes an empty working set; `ws-add` / `ws-remove` move a project in and out: `APP/DashboardCommand.java:58-60`, `459-513`.

### Remotes for change sets and preferences

57. `changes-remote`: makes the repository when there is none, sets the remote, pushes only what adds to it: `APP/DashboardCommand.java:49-52`, `134-140`, `435-456`; `APP/RepositoryRemote.java:203-216`.
58. `preferences-remote`: committed on a branch named for the knowledge base; should be private: `APP/DashboardCommand.java:53-56`, `445-448`; `APP/RepositoryRemote.java:218-231`.
59. The `-check` forms say, step by step, what the command would do: `APP/DashboardCommand.java:49`, `53`, `138-139`, `447-455`; `APP/RepositoryRemote.java:117-140`.
60. `preferences-send`: commits and pushes; nothing while the knowledge base is open in Komet; nothing merged: `APP/DashboardCommand.java:57`, `124-133`; `APP/RepositoryRemote.java:269-281`.

### Keeping the dashboard current

61. `dashboard-latest`: the newest IKE Dashboard on Nexus: `APP/DashboardCommand.java:73`, `156-160`.
62. `self-update [application]`: replaces the running dashboard, or the one named, with the newest once the command has ended, and opens it: `APP/DashboardCommand.java:74-75`, `161`, `205-226`.

### Window labels named in the topic

63. *Copy to a new folder…* `APP/DashboardView.java:3759`; *Move to Trash…* (`"Move to " + Finder.trashName() + "…"`) `APP/DashboardView.java:3779`; *Install from a folder…* `APP/DashboardView.java:1719`; *Open* `APP/DashboardView.java:1828`; *Running* (`Running (n)`) `APP/DashboardView.java:242`; *Projects* `APP/DashboardView.java:166`.

## Left out

- **Commands left out as internal, diagnostic or for developers only** (the "Unknown command" message and the class comment list them, `APP/DashboardCommand.java:39-47`, `103-122`, `166`):
  - `heap`: prints the memory rule's arithmetic for each knowledge base beside the Komets running; a diagnostic of the sizing rule.
  - `nexus`: lists the stores on Nexus by artifact id and repository name; for a user, the Nexus window does this (another topic's).
  - `komet-latest [repository-url]` and `komet-install [folder] [repository-url]`: find and install the newest Komet from a named repository; developer use, not in this topic's given scope (the window's Notices installs a newer Komet).
  - `download <groupId:artifactId:version> <classifier>`: takes Maven coordinates and a classifier; developer use.
  - The third program, `ike-dashboard-jcmd` (`ike-dashboard/ike-dashboard-app/pom.xml:222-225`): internal, used by `quit` for the threads.
  - Running `DashboardCommand` from the source folder with a JDK (README): developer use.
- **Arguments and options left out**: `dashboard-latest [repository-url]` (another repository, developer use); the other `kb-new` properties (`kind`, `collection`, `rocks`, `groupId`) beyond a mention of `[property=value …]`; the environment variables `IKE_DASHBOARD_TOOLING_VERSION`, `IKE_DASHBOARD_PLATFORM_VERSION` and `IKE_ASSISTANT=none` (developer or internal); that `by=` needs `for=` (the refusal says so).
- **Internals left out**: the system properties `ike.started.for` and `driver.port`; the stack trace's file names and where Komet's log folder is read from; the self-update's staging folder, `.sha1`, `codesign` and `spctl` checks; the copy's refusal of a change set being written (`.spool`); that `for=` is not kept by older Komets or on Windows (the reply says so).
- **Cut for length**: the dashboard's log (`dashboard-<yyyyMMdd>.log` in `~/Library/Logs/IKE Dashboard` or `%LOCALAPPDATA%\IKE Dashboard\logs`), which records each command, how it ended, and the reply of a changing command (`APP/DashboardCommandLine.java:48-49`, `66-79`; `APP/WindowCommands.java:316-317`; `APP/DashboardSettings.java:107-111`); `komet-trash`'s refusal of a version installed twice; `self-update`'s refusal of a translocated dashboard and its reply when the dashboard is already the newest; the exact columns of `list` and `running`; the `authors` lines for earlier addresses and the file.
- **Another topic's**: what each window action does in the window (copies, trial copies, upgrades: `dashboard-knowledge-base-copies`; who Komet opens as and the memory question: `dashboard-opening-komet`; the Komet tab, Running list, Quit and the terminate signal in full: `dashboard-komet-versions`; repositories and remotes: `dashboard-change-sets`; projects and working sets: `dashboard-projects`).
- **Design, not built**: addition 6 of decision 25 in `dev-ike-dashboard` (`open` run over SSH on another Mac passing the launch to the dashboard running there) is not built (`ike-lab-documents/topics/src/docs/asciidoc/network.ike.lab/dev/ike-dashboard.adoc`, decision 25, "Addition 6 is not built"). Design rationale and the alternatives of decision 25 are left out as rationale.
- **README wording not followed**: the README's example path is `$HOME/Applications/IKE Dashboard.app/…`; the topic gives `/Applications`, where the installer puts it (claim 4), and mentions `~/Applications` as the other place. The README says a refusal gives its reason "in one line"; the code writes the reason alone, which for the memory question and `quit` is several lines (`APP/WindowCommands.java:508-510`, `730`), so the topic says "its reason alone".

## Not checked

- The Windows program's file name `ike-dashboard.exe` and its place at the top of the `IKE Dashboard` folder follow from jpackage's `--add-launcher` naming (`pom.xml:220-221`) and the code's note that a launcher on Windows is `<image>\<launcher>.exe` (`APP/SelfUpdate.java:249`); no code in the repository spells out the file name itself.
- That the `.pkg` installs into `/Applications` rests on the postinstall script's comment and its `$2/IKE Dashboard.app` (`postinstall:5-7`); `installer-mac.args` names no install folder, so jpackage's default applies.

## Figures

None. The topic is a reference of commands; a picture of a terminal would repeat the text, and the window's side is pictured in the topics it cross-references.
