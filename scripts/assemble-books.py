"""Write each book of ike-user-guide, its Komet contents file, the all-topics preview and the
assemblies registry from one ordered list per book, so they agree.

Only topics whose file exists are written in; pass --check to list missing ones.

Every book's header turns off the web fonts and the font icons, so its one HTML page
names nothing on the network: an application opens it from its class path, offline.

    python3 scripts/assemble-books.py [--check]
"""
import sys
from pathlib import Path

H = Path(__file__).resolve().parent.parent
LIBRARY = H / "topics/src/docs/asciidoc/network.ike.guides"
LIB = LIBRARY / "library"

KOMET_VERSION = "26.1213.949"

# Each book: its id (the module, the book id and the document name), the topic package
# it reads, its title, its header lines after the title, its preface, its description
# for the assemblies registry, and its contents: (chapter heading, or None for a topic
# that is a chapter of its own, [topic file names]).
BOOKS = [
    {
        "id": "using-komet",
        "package": "komet",
        "title": "Using Komet",
        "header": [
            ":description: How to use Komet: the building blocks of a knowledge base, IKE "
            "Documents, decision blocks, concept sets, the Komet Assistant and knowledge bases.",
            f":komet-version: {KOMET_VERSION}",
        ],
        "preface": [
            "This book is the help for Komet, the IKE Network's application for knowledge bases "
            "and the documents written from them.",
            "It starts with Komet's first windows and the building blocks every knowledge base "
            "is made of: concepts, patterns and semantics, STAMPs, views, definitions and the "
            "hierarchy.",
            "Then it takes each part of Komet in turn: IKE Documents, decision blocks, concept "
            "sets and clauses, the Komet Assistant, and knowledge bases.",
            "",
            "The pictures are taken from Komet {komet-version}, opened on the starter set's "
            "knowledge base.",
            "A Komet of another version may look a little different.",
        ],
        "registry": "The help for Komet's users: getting started, the building blocks,\n"
                    "      IKE Documents, decision blocks, concept sets and clauses,\n"
                    "      the Komet Assistant, and knowledge bases.",
        "contents": [
            (None, ["getting-started"]),
            ("The building blocks", ["concepts", "patterns-and-semantics", "stamps", "views",
                                     "definitions", "navigation"]),
            ("IKE Documents", ["stamped-document", "opening-a-document", "side-panel",
                               "document-editing", "document-pages", "document-tables",
                               "document-annotations"]),
            ("Decision blocks", ["decision-blocks", "calculator-blocks", "benefit-risk-blocks"]),
            ("Concepts and sets", ["concept-sets", "complex-clauses"]),
            ("The Komet Assistant", ["assistant", "instruction-editor", "rules", "actions"]),
            ("Knowledge bases", ["knowledge-base-composition", "kinds-of-data", "stores",
                                 "knowledge-sets", "trash"]),
        ],
    },
    {
        "id": "ike-dashboard",
        "package": "dashboard",
        "title": "Using the IKE Dashboard",
        "header": [
            ":description: How to use the IKE Dashboard: Notices, knowledge bases and their "
            "folders, opening Komet, Komet versions, change sets, projects and the "
            "ike-dashboard command.",
        ],
        "preface": [
            "This book is the help for the IKE Dashboard, the IKE Network's application that "
            "keeps Komet and your knowledge bases current on your computer.",
            "It starts with the Dashboard's window, then takes each of its views in turn: "
            "Notices, knowledge bases and their folders, Komet versions, and projects, and ends "
            "with the command that does the window's work from a terminal.",
        ],
        "registry": "The help for the IKE Dashboard's users: its window, Notices,\n"
                    "      knowledge bases and their folders, opening Komet, Komet versions,\n"
                    "      change sets, projects, and the ike-dashboard command.",
        "contents": [
            (None, ["getting-started"]),
            (None, ["notices"]),
            ("Knowledge bases", ["knowledge-bases", "opening-komet", "knowledge-base-copies",
                                 "change-sets"]),
            (None, ["komet-versions"]),
            (None, ["projects"]),
            (None, ["command-line"]),
        ],
    },
]

HEADER = [":doctype: book", ":toc: left", ":toclevels: 2", ":icons!:", ":webfonts!:",
          ":data-uri:", ":author: IKE Network"]


def path(book, name):
    return LIBRARY / book["package"] / f"{name}.adoc"


def title(book, name):
    for line in path(book, name).read_text(encoding="utf-8").splitlines():
        if line.startswith("= "):
            return line[2:].strip()
    raise SystemExit(f"{book['package']}/{name} has no title")


def include(book, name, offset):
    return f"include::{{adoc}}/network.ike.guides/{book['package']}/{name}.adoc[leveloffset=+{offset}]\n"


def topic_id(book, name):
    return f"{book['package']}-{name}"


missing = [f"{b['package']}/{n}" for b in BOOKS for _, names in b["contents"] for n in names
           if not path(b, n).exists()]
if "--check" in sys.argv:
    print("missing:", missing)
    sys.exit(0)

index = ["= IKE User Guide Topics\n" + "\n".join(HEADER) + "\n\n"
         "// All-topics preview for authoring: every topic of the library, book by book, so\n"
         "// every cross reference resolves in one document.\n\n"]
asm = ["# Assembly registry — IKE User Guide topic library\nassemblies:\n"]

for book in BOOKS:
    text = [f"= {book['title']}\n" + "\n".join(HEADER + book["header"]) + "\n\n"
            "[preface]\n== About this book\n\n" + "\n".join(book["preface"]) + "\n\n"]
    nav = []
    index.append(f"= {book['title']}\n\n")
    asm.append(f"  - id: {book['id']}\n    file: {book['id']}.adoc\n    title: \"{book['title']}\"\n"
               f"    description: >\n      {book['registry']}\n    sections:\n")
    for chapter, names in book["contents"]:
        present = [n for n in names if path(book, n).exists()]
        if not present:
            continue
        if chapter is None:
            for n in present:
                text.append(include(book, n, 1) + "\n")
                index.append(include(book, n, 1) + "\n")
                nav.append(f"* xref:{topic_id(book, n)}.adoc[]\n")
                asm.append(f"      - heading: \"{title(book, n)}\"\n        topic-refs:\n"
                           f"          - {topic_id(book, n)}\n")
            continue
        text.append(f"== {chapter}\n\n")
        index.append(f"== {chapter}\n\n")
        asm.append(f"      - heading: \"{chapter}\"\n        topic-refs:\n")
        for i, n in enumerate(present):
            text.append(include(book, n, 2) + "\n")
            index.append(include(book, n, 2) + "\n")
            nav.append(("* " if i == 0 else "** ") + f"xref:{topic_id(book, n)}.adoc[]\n")
            asm.append(f"          - {topic_id(book, n)}\n")
    module = H / book["id"]
    (module / "src/docs/asciidoc").mkdir(parents=True, exist_ok=True)
    (module / "src/docs/asciidoc" / f"{book['id']}.adoc").write_text(
        "".join(text).rstrip() + "\n", encoding="utf-8")
    (module / "src/main/help").mkdir(parents=True, exist_ok=True)
    (module / "src/main/help/nav.adoc").write_text("".join(nav), encoding="utf-8")

(LIB / "index.adoc").write_text("".join(index).rstrip() + "\n", encoding="utf-8")
(LIB / "topic-registry").mkdir(parents=True, exist_ok=True)
(LIB / "topic-registry/assemblies.yaml").write_text("".join(asm), encoding="utf-8")
print("missing:", missing)
