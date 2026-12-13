# Evidence: komet-knowledge-sets (Knowledge sets)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/knowledge-sets.adoc`

Judgement asked for: most of the authoring cycle (genesis, writing the ledger, the four
projections, promotion of captured edits into source, the release pass) is a developer's
Maven work. The topic is written around what is done in Komet: opening the knowledge base the
set makes, checking it, reading the change sets edits write, what a rebuild keeps and loses,
and opening a released set. Creation and building are kept to two short paragraphs. The rest
belongs in a later developer book.

## Checked

1. A knowledge set is a terminology kept as source in a project of its own; building replays it; releases are standalone protobufs. `ike-starter-set/pom.xml:20-27`, `ike-starter-set/README.md:3-4`
2. The starter set contains the concepts Komet itself names (the kernel and Komet's terms are binding classes of the set). `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/Ike.java:51-62`
3. The starter set's root is _IkeFoundation root (IkeFoundation)_. `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/Ike.java:75-77`
4. Goal names `starter-set-create-draft` and `starter-set-create-publish`. `ike-tooling/ike-maven-plugin/src/main/java/network/ike/plugin/IkeGoal.java:378,381`
5. The goals take `-DsetName` and `-DgroupId` (both required). `ike-tooling/ike-maven-plugin/src/main/java/network/ike/plugin/StarterSetCreateParameters.java:35-47`
6. The draft writes nothing and shows the semantic tag as a headline item. `ike-tooling/ike-maven-plugin/src/main/java/network/ike/plugin/StarterSetCreateDraftMojo.java:26-31`
7. The semantic tag ends every concept's fully qualified name at birth ("lives in every birth FQN forever"). `ike-tooling/ike-maven-plugin/src/main/java/network/ike/plugin/StarterSetCreateParameters.java:49-55`; the starter set's tag `(IkeFoundation)`: `Ike.java:77`
8. Publish mints the permanent identity, creates the project, and builds it to prove it. `ike-tooling/ike-maven-plugin/src/main/java/network/ike/plugin/StarterSetCreatePublishMojo.java:35-44`
9. `mvn install` exports the set and assembles, classifies and installs the knowledge base. `ike-starter-set/README.md:13-14`; export: `ike-starter-set/ike-changeset/pom.xml:62-73`; assembly bound to package: `ike-tooling/ike-maven-plugin/src/main/java/network/ike/plugin/KbAssembleMojo.java:78-79`; `ike-starter-set/ike-kb/pom.xml:68-93`
10. Classification is on by default, so the knowledge base is navigable at once (no reasoner run in Komet needed). `ike-tooling/ike-maven-plugin/src/main/java/network/ike/plugin/KbAssembleMojo.java:127-132`; `ike-komet-wsr/ike-knowledge-provider/src/main/java/network/ike/knowledge/provider/ChronologyStoreAssembler.java:53-62`
11. The starter set installs into a folder named _ike-kb_ where Komet's store list finds it. `ike-starter-set/ike-kb/pom.xml:57-61,87`; Komet lists folders under its store root that contain a store: `ike-komet-wsr/tinkar-core/provider/data-spinedarray64-provider/src/main/java/dev/ikm/tinkar/provider/spinedarray64/SpinedArray64Provider.java:1073-1093`
12. The assembled store is a 64-bit Spined Array store, opened with *Open 64-bit SpinedArrayStore*; one too large for the heap is assembled as a Rocks store, *Open Rocks KB*. `ike-komet-wsr/ike-knowledge-provider/src/main/java/network/ike/knowledge/provider/ChronologyStoreAssembler.java:118,121,218-233`; label: `SpinedArray64Provider.java:1063`
13. The startup window is titled *KOMET Startup*, with a data source choice and *OK*. `ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppPages.java:129`; `ike-komet-wsr/komet-desktop/src/main/resources/dev/ikm/komet/desktop/SelectDataSource.fxml:19-28`
14. A knowledge base open in another Komet is greyed, with the reason beside its name. `ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/SelectDataSourceController.java:243-270`
15. The user screen has *choose user* and *SIGN IN*. `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/loginauthor/LoginAuthor.fxml:21-23`; shown after the knowledge base loads: `ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/App.java:753-756`
16. *choose user* offers the leaf concepts under the User concept, read with stated navigation beside inferred; that concept is named _Author_. `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/loginauthor/LoginAuthorController.java:61-72`; `ike-komet-wsr/tinkar-core/terms/src/main/java/dev/ikm/tinkar/terms/KernelConcept.java:74-77`
17. The journal has *Navigator* and *Search* trays (and a *Reasoner* one). `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/journal/journal.fxml:239,268,280`; `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/journal/JournalController.java:1997-2004`
18. The assembly registers its inputs, which the Knowledge Base Composition card shows. `ike-komet-wsr/ike-knowledge-provider/src/main/java/network/ike/knowledge/provider/ChronologyStoreAssembler.java:405-410`; card: `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/composition/KnowledgeBaseCompositionCard.java:74`; sections: `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/composition/KnowledgeBaseComposition.java:460,503,514`
19. Each committed (published) change to ubiquitous data is written to the knowledge base's own change sets as well as the store. `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/entity/ChangeSetWriterService.java:5-19`; `ike-komet-wsr/tinkar-core/provider/changeset-writer-provider/src/main/java/dev/ikm/tinkar/provider/changeset/ChangeSetWriterProvider.java:80-87`
20. *Tools* has *Summarize Change Set…*, *Inspect Change Set…*, *Verify Change Set…*. `ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppMenu.java:270-293`
21. The change set chooser opens on the open knowledge base's change sets folder. `ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppMenu.java:399-416`
22. The summary reports concept by concept, with names resolved from the open knowledge base. `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/entity/maintenance/ChangeSetSummarizer.java:64-84`
23. Inspect shows how the file is made; Verify reports whether it conforms to its format. `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/entity/changeset/ChangeSetInspection.java:38-42`; `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/entity/changeset/ChangeSetVerification.java:38-47`
24. While Komet is still writing a change set (a `.spool` file), Maven stops and asks for the knowledge base to be closed. `ike-tooling/ike-maven-plugin/src/main/java/network/ike/plugin/ChangeSetHarvest.java:38-52`; `ChangeSetWriterProvider.java:106-107`
25. A rebuild replaces the installed knowledge base; change sets in it are copied into the project and replayed when the project names a change-set directory, otherwise Maven refuses. `ike-tooling/ike-maven-plugin/src/main/java/network/ike/plugin/KbAssembleMojo.java:139-180,676-705`
26. Windows and the chosen views (the store's preferences) are kept across the install; everything else in the folder is deleted and replaced. `ike-komet-wsr/ike-knowledge-provider/src/main/java/network/ike/knowledge/provider/ChronologyStoreAssembler.java:439-458`; preferences live in the store's `preferences` folder: `ike-komet-wsr/komet/preferences/src/main/java/dev/ikm/komet/preferences/KometPreferencesImpl.java:48,77`
27. Local data (conversations) is written outside the harvested `changeSets` folder, so a rebuild loses it. `ChangeSetWriterProvider.java:80-87,111`; harvest walks only `changeSets`: `ChangeSetHarvest.java:26,39`
28. An exported conversation is read into another knowledge base with *File › Import Dataset…*. `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/storage/ExportToFile.java:111`; `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/changeset/ImportController.java:226-230`
29. The starter set publishes _reasoned-pb_ (classified) and _unreasoned-pb_ (stated) exports of the whole set to Maven. `ike-starter-set/pom.xml:24-27`; `ike-starter-set/ike-kb/pom.xml:130-145`
30. *New 64-bit SpinedArrayStore* offers *Download from Maven…*. `SpinedArray64Provider.java:1110`; `ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/datasource/maven/ProviderArtifactQualifier.java:85-86`; `SelectDataSourceController.java:305-308`; `SelectDataSource.fxml:32-33`
31. The dialog is titled *Download IKE Protobuf from Maven*, with *Repository*, *Search*, *Group Id*, *Artifact Id*, *Version*, *Classifiers*, *Download*. `ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/datasource/maven/MavenDataSourceDialogController.java:257-260`; `ike-komet-wsr/komet-desktop/src/main/resources/dev/ikm/komet/desktop/datasource/maven/MavenDataSourceDialog.fxml:18-84`
32. *Classifiers* starts as _reasoned-pb_ first. `MavenDataSourceDialogController.java:290`; `ProviderArtifactQualifier.java:129`
33. After a download the dialog closes and the file is selected in the list. `MavenDataSourceDialogController.java:1553-1555`; `SelectDataSourceController.java:494-500`
34. *New folder name*, proposed from the selected file. `SpinedArray64Provider.java:1111`; `SelectDataSourceController.java:521-535`
35. *File › Import Dataset…* is in the File menu with a knowledge base open. `ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppMenu.java:187-196`
36. The import dialog: drag and drop, *BROWSE*, *IMPORT*; it loads a protobuf zip (an export or a change set). `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/changeset/import.fxml:12-43`; `ImportController.java:83,239`
37. A local import is registered, with the file's name and checksum, which the Composition card shows after *Refresh*. `ImportController.java:259-262`; `ike-komet-wsr/tinkar-core/importer/importer-api/src/main/java/dev/ikm/tinkar/importer/registry/Registry.java:325-334`; `KnowledgeBaseCompositionCard.java:129`

## Left out

- The ledger form: declared stamps, `.at(stamp)` scopes, retire verbs, functional sections, `KnowledgeSetSource`, service registration, replay tests (creation topic). Developer work, internal.
- Identity derivation: type-5 UUIDs from birth FQNs, adoption with `concept(fqn, uuid)`, the three identity tiers and the idiomatic seed (identity topic). Internal; tiers 1 and 3 are partly plans (`#938`, `#939` not built).
- The module family and the four projections table (`-terms`, `-bindings`, `-changeset`, `-doc`, `-kb`), goals `ike:knowledge-bindings` and `ike:knowledge-export`, `koncepts.yml`, the doc module's glossary cross-check. Developer work.
- The `<inputs>` roles (`STORE_SEED`, `PB`, `CHANGESET`, `SOURCE`) and the base-first ordering. Developer work. Also out of date in the lab: the starter set now assembles the set alone (no 20251009 base) and releases standalone `unreasoned-pb` / `reasoned-pb` rather than a `changeset` artifact (`ike-starter-set/ike-changeset/pom.xml:16-22`).
- The lab's capture path `~/Solor/<set>-kb/changeSets/*ike-cs.zip` is out of date: knowledge change sets are under `changeSets/src/main/resources` (`ChangeSetWriterProvider.java:82`), named `<module> [<id>] <user> <time> <random> ike-cs.zip`. File paths are left out of the topic anyway.
- Adding captured change sets by hand as `CHANGESET` inputs: superseded by `changeSetDirectory` harvest and replay in `ike:kb-assemble` (`KbAssembleMojo.java:149-158`); the topic says only that Maven keeps or refuses. `-Dike.kbAssemble.discardChangeSets` and `changeSetModules` parking left out as developer detail. Note: the starter set's own `ike-kb` sets no `changeSetDirectory`, so after edits in Komet its rebuild is refused.
- Promotion of captured edits into ledger source by restatement; `ike:knowledge-lift` (`#847`) is not built. Not stated in the topic, since it is a manual developer act with no code to confirm.
- The stated-navigation derivation at assembly and the reasoned export spanning all time (build-verify topic). Internal.
- Verification checks named in the lab that could not be tied to an on-screen control: the multi-parent badge on dual-parented sub-roots; "the semantic tag finds every member" (not every concept of the starter set carries the tag, since it restates baseline concepts such as _Author_). Replaced by plain navigation and name search.
- Release mechanics: version bumping and never reusing versions, the manual release pass (counts, dangling references, diff), the release verifier (`#852`, not built; `ike:knowledge-verify` PRESENCE and FIT_REFERENCES checks run in the starter set's build). Developer work.
- The discipline topic's standing rules and limitations table (view keys, provider dependency, one store per JVM). Internal or plans.
- `ike:kb-create-*` / `ike:kb-remote-*` (knowledge-base projects with an extension of change sets authored in Komet) and the *Exchange* menu (*Info*, *Pull*, *Sync*): a related but separate subject, out of this topic's scope.
- The `-Dike-kb.install.directory` override for a second build: developer detail.

## Not checked

- "Each should stand where the set places it" and "search for the names the set gives" are instructions, not behaviour claims; the trays exist (item 17), but how a given set's concepts appear depends on the set.
- That *Search* finds a concept by any of its names was not traced through the search provider; it is ordinary Komet search behaviour.

## Figures

### knowledge-sets-open-built

- Set up: build the starter set so that its knowledge base is installed as _ike-kb_ (no licensed content). Start Komet. On the *KOMET Startup* screen choose *Open 64-bit SpinedArrayStore* in the data source choice and select _ike-kb_ in the list. Do not choose *OK*.
- Take: the whole startup window (`#rootBorderPane`; the controls are `#dataSourceChoiceBox` and `#fileListView`), on a window of modest size.
- Caption: Opening the knowledge base the starter set makes.
- Alt text: The KOMET Startup screen with Open 64-bit SpinedArrayStore chosen as the data source and ike-kb selected in the list of knowledge bases.

### knowledge-sets-change-set-summary

- Set up: open the starter set's _ike-kb_ as above and sign in. Make one small edit to a starter-set concept, for example add a synonym to _IkeFoundation root (IkeFoundation)_, and publish it. Quit Komet so the change set is finished, start it again on _ike-kb_, then choose *Tools › Summarize Change Set…* and open the newest change set in the chooser.
- Take: the summary window, titled *Change Set Summary — <file name>* (`ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/maintenance/ChangeSetSummaryWindow.java:82`), scrolled to the per-concept section.
- Caption: A change set's summary, concept by concept.
- Alt text: The Change Set Summary window listing the concept edited, with counts of its descriptions, definitions and navigation.

### knowledge-sets-download-from-maven

- Set up: start Komet. On the *KOMET Startup* screen choose *New 64-bit SpinedArrayStore*, then *Download from Maven…*. In the dialog type _network.ike.foundation_ as *Group Id* and _ike-starter-set_ as *Artifact Id*, pick a version from *Version*, and leave *Classifiers* as Komet fills it (_reasoned-pb, unreasoned-pb, pb, changeset_). Do not download. If the repository needs credentials, use a local repository (the dialog browses the local Maven repository with no connection) so that no credentials show.
- Take: the dialog (`#rootVBox` of `MavenDataSourceDialog.fxml`).
- Caption: Downloading a released set from Maven.
- Alt text: The Download IKE Protobuf from Maven dialog with the starter set's group and artifact entered, a version chosen, and reasoned-pb first among the classifiers.
