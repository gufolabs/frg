# Federated Requirements Graph (FRG)

Federated Requirements Graph (FRG) is an open methodology for describing product requirements, their dependencies, and the evidence that proves they are satisfied.

FRG provides a common language between people, projects, and AI agents.

## The Problem

Modern software development has many ways to track work:

- issue trackers describe tasks;
- source code describes implementation;
- tests describe verification;
- documentation describes knowledge.

But there is often no explicit model of **what the product must become** and **how different capabilities depend on each other**.

FRG introduces this missing layer.

## Core Concepts

FRG is built around three main concepts:

### Requirement

A Requirement describes what the product must provide.

It is a statement about the required state of the system.

A Requirement is not a task and does not prescribe implementation.

### Condition

A Condition describes what must be true for a Requirement to be satisfied.

Conditions create a graph of dependencies between requirements.

A condition may reference:

- another requirement in the same project;
- a requirement from another project through federation;
- an external artifact.

### Evidence

Evidence is an artifact that demonstrates that a requirement is satisfied.

Evidence may be:

- automated test results;
- metrics;
- CI reports;
- manual acceptance records;
- external confirmations.

Evidence proves compliance but does not define intent.

## Federation

FRG allows projects to depend on requirements from other projects.

Example:
```
Project A
requires:
Project B / REQ-001@v1
```


This means:

- Project B declares that it satisfies requirement `REQ-001` in version `v1`.
- Project A relies on this declaration.

Federation creates explicit contracts between projects without requiring shared implementation.

## Requirements Are Not Tasks

FRG separates product intent from implementation.
```
Requirement
|
+-- Conditions
|
+-- Evidence
```
```
Task
|
+-- Code changes
+-- Reviews
+-- Commits
```

Tasks may change.
Implementation may change.

The required product state remains stable.

## Designed for Humans and AI Agents

FRG requirements provide a structured source of product knowledge.

Humans can use them to:

- understand product goals;
- manage dependencies;
- define acceptance criteria.

AI agents can use them to:

- understand product intent;
- reason about changes;
- navigate dependencies;
- evaluate evidence.

## Quick Start

Start here:

- [Quick Start](docs/quick-start.md)

Choose your role:

- Product Owner
- Analyst
- Developer
- QA
- AI Agent

## Specification

FRG specification defines:

- repository structure;
- requirement format;
- condition syntax;
- evidence model;
- federation rules;
- validation rules.

## Reference Implementation

gufo-frog is the reference implementation of FRG.

## License

The FRG Specification is licensed under CC BY 4.0.

The reference implementation is licensed separately.