---
hide:
- navigation
---
# FAQ

## General

### Why does FRG exist?

Software projects inevitably accumulate requirements. They live in issue trackers, wikis, spreadsheets, design documents, pull requests, and people's heads.

FRG was created to make requirements a first-class part of the project itself. Requirements should evolve together with the source code, be versioned, reviewed, and available wherever the project exists.

### Why another specification? Aren't there already enough formats?

Because FRG is not trying to invent a better document format. It is trying to make project knowledge versioned, federated, machine-readable, and naturally integrated into Git.

### Is FRG a requirements management methodology?

**No.**

FRG is a specification for representing, organizing, and exchanging requirements.

It does not prescribe how projects gather requirements, prioritize work, estimate effort, or manage releases.

Projects remain free to use Agile, Scrum, Kanban, Waterfall, Shape Up, or any other engineering methodology.

### Is FRG only useful for large projects?

**No.**

Small projects benefit from having explicit knowledge just as much as large ones.

In fact, individual developers often discover that documenting recurring decisions saves time when returning to the project months later—or when working with AI assistants.

### Can I adopt FRG gradually?

**Yes.**

FRG is intentionally incremental.

A project does not need to document every requirement before it can benefit from the specification.

Most teams start with a handful of important requirements and expand the collection as the project evolves.

The specification is designed to grow with the project rather than requiring a complete specification upfront.

### Will FRG make my project more bureaucratic?

Not if used as intended.

FRG is not about writing more documents.

It is about recording knowledge that already exists but is currently scattered across review comments, issues, chat discussions, and maintainers' memories.

The goal is to reduce repeated discussions, not create additional process.

## FRG and Existing Tools

### Why not use Jira, GitHub Issues, or another issue tracker?

Issue trackers are excellent for managing work.

Requirements are knowledge.

A requirement should remain part of the project long after the issue that introduced it has been closed. It should be versioned together with the code, reviewed through pull requests, and available to anyone who checks out the repository.

FRG complements issue trackers instead of replacing them.

## Why not use a requirements management system?

Traditional requirements management tools usually introduce another service, another database, another user interface, and another synchronization problem.

FRG takes a different approach.

The repository is the source of truth.

There is no central server, proprietary storage, or mandatory web application. If you can clone a Git repository, you already have everything you need.

### Why doesn't FRG include workflow, approvals, or issue states?

Because those belong to project management.

FRG intentionally separates **requirements** from **work**.

A requirement may exist for years, while dozens of issues, pull requests, and releases come and go implementing or improving it.

## Is FRG replacing documentation?

No.

Documentation explains *how* something works.

Requirements explain *what* the project expects to be true.

Both serve different purposes and complement each other.

### Why store requirements in Git?

Because requirements evolve exactly like source code.

Keeping them in Git means they benefit from everything developers already use every day:

* version history;
* branches;
* pull requests;
* code review;
* tags;
* releases;
* offline work.

No additional workflow needs to be introduced.

### Why are requirements just Markdown files?

Because plain text lasts.

Markdown is human-readable, easy to review, easy to merge, and supported by virtually every development platform.

Unlike proprietary formats, Markdown can be edited with any text editor and remains accessible for decades.

### Why not store requirements in YAML or JSON?

Because people write requirements far more often than machines do.

Markdown is pleasant to read, easy to review in pull requests, and naturally supports explanations, rationale, examples, and references.

Structured metadata belongs in the front matter; the requirement itself remains a document.

## Requirements, Evidence, and Knowledge

### Why separate requirements from evidence?

Because they answer different questions.

A requirement describes **what should be true**.

Evidence demonstrates **whether it is true**.

Keeping them separate allows the same requirement to be evaluated in different repositories, releases, products, or environments without rewriting the requirement itself.

### Can requirements depend on other requirements?

Yes.

Real systems are built from other systems.

FRG allows requirements to reference and build upon other requirements, whether they belong to the same repository or to another project.

This makes it possible to construct reusable requirement libraries instead of copying the same text across multiple projects.

### Why is it called a Federated Requirements Graph?

Because requirements are not limited to a single repository.

Projects can reference requirements published by other projects, creating a graph of reusable knowledge instead of isolated documents.

This federation is one of the defining characteristics of FRG.

### Does every project rule need to be documented from the beginning?

No.

FRG is intended to evolve together with the project.

Most projects discover their engineering practices over time. A recurring review comment, an architectural mistake, or an unexpected AI-generated solution often reveals an implicit rule that previously existed only in the maintainers' minds.

When this happens, the rule can simply be added as a new requirement.

Over time, the project builds an increasingly complete body of explicit knowledge. Future contributors—both humans and AI agents—benefit from the accumulated experience instead of repeating the same mistakes.

In this sense, FRG serves as a continuous feedback mechanism that transforms lessons learned into permanent project knowledge.

## FRG and AI Agents

### Is FRG designed for AI agents?

**Yes.**

Requirements written as structured Markdown become part of the project's knowledge base.

They can be indexed, searched, referenced, summarized, translated, and reasoned about by modern AI agents without any proprietary integrations or exports.

The same files are equally readable by humans and machines.

### Can FRG work without AI?

**Absolutely.**

FRG is designed for humans first.

Requirements are plain Markdown documents that can be reviewed, discussed, and versioned like any other part of the project.

AI agents simply benefit from the fact that these documents are already structured and machine-readable.

## Does FRG replace AI skills?

**No.**

AI skills define **how** an agent performs a task.

FRG defines **what** the project expects the outcome to satisfy.

A skill may tell an agent how to write Python code, review a pull request, or generate documentation. FRG requirements provide project-specific constraints that refine this behavior.

The two are complementary. Skills provide general capabilities, while FRG captures the knowledge and conventions unique to a particular project.

### Can FRG define coding style and development practices?

**Yes.**

One of the primary goals of FRG is to make project-specific expectations explicit.

Instead of relying on prompts such as "write code in our style" or expecting contributors to infer conventions from the existing codebase, projects can express those expectations as requirements.

These requirements may cover coding style, architectural decisions, testing practices, documentation standards, API conventions, review policies, or any other engineering practice.

For AI agents, this significantly reduces ambiguity. Rather than inventing solutions, the agent is guided by the project's own requirements.

### Can I use FRG without the reference implementation?

Absolutely.

FRG is an open specification.

The repository layout and document format are fully defined by the specification. Any implementation that follows the specification can read, validate, and process FRG repositories.

## Technical Properties

### Does FRG require a server?

No.

FRG is repository-first.

A repository can be hosted anywhere—or nowhere.

The specification does not require any central service, cloud platform, or vendor infrastructure.

## Is FRG tied to a particular programming language?

**No.**

FRG is language-agnostic.

Any project that uses Git and Markdown can adopt the specification, regardless of its programming language or technology stack.

## Procurement and Compliance

### Can FRG be used to organize a tender?

Yes.

An FRG repository does not need to contain source code.

A customer can publish a repository that contains only requirements describing the desired system, product, or service. Those requirements become the technical specification for the procurement process.

Because the requirements are version-controlled and written as plain text, they can be reviewed, discussed, refined, and referenced throughout the entire tender process.

### Can FRG be used by tender participants?

Yes.

One of the key ideas behind FRG is the separation of **requirements** from **evidence**.

In a procurement scenario, the customer defines the requirements. Suppliers do not modify those requirements. Instead, they provide evidence demonstrating how their solution satisfies them.

This evidence may include documentation, test results, certifications, architecture descriptions, demonstrations, source code, or any other artifacts appropriate for the project.

The same set of requirements can therefore be evaluated independently by multiple participants, each providing their own evidence while referencing the same specification.

This separation creates a clear boundary of responsibility:

> *Requirements belong to the customer. Evidence belongs to the supplier.*

This principle allows FRG to be used as a neutral foundation for transparent procurement processes, where expectations are defined once and each participant can independently demonstrate compliance.
