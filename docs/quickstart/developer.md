# Developer Guide

## Who is Developer

Developer implements changes required to satisfy product requirements.

Developer is responsible for deciding **how** the required product state will be achieved.

FRG does not prescribe implementation details, programming languages, architecture, or development workflow.

The Developer receives requirements and turns them into working changes that move the product toward the required state.

A requirement may be directly visible to the Developer or may be represented through implementation tasks created from that requirement.

## Requirement

For Developer, a requirement describes the state that the product must achieve.

A requirement is not a task.

A task describes an action:

> Add support for AES-256 encryption.

A requirement describes the expected result:

> The system must support AES-256 encryption.

The difference is important:

- the requirement defines **what must exist**;
- the task defines **what someone needs to do** to make it exist.

FRG does not limit the Developer's choice of implementation.

The same requirement can be satisfied by different technical solutions.

Example:

Requirement:

> The system must support SNMPv3 with AES-256 encryption.

The implementation may involve:
- changing an existing component;
- adding a new library;
- integrating an external dependency;
- modifying configuration handling.

All these are implementation choices. The requirement remains unchanged.

## Condition

For Developer, condition describes dependencies and constraints that affect implementation.

Conditions show what must already exist or become true for a requirement to be satisfied.

A condition may reference:

- another requirement inside the same project;
- a requirement from another project through FRG federation;
- an external artifact.

Example:

Requirement:

> NOC must support SNMPv3 with AES-256 encryption.

Condition:

> Gufo SNMP version v1 must satisfy the requirement for AES-256 support.

In this case, the Developer understands that the required capability is provided externally and should not necessarily be implemented again.

Conditions provide context about dependencies, but they do not prescribe implementation.

## Evidence

For Developer, evidence is the formal proof that the implemented changes satisfy the requirement.

Evidence answers the question:

> "How can we demonstrate that my implementation provides the required result?"

Evidence may be:

- automated tests;
- CI results;
- generated metrics;
- technical reports;
- other verifiable artifacts.

The Developer may create evidence directly or provide changes that allow QA or automation systems to create it.

Evidence is not a description of the implementation.

It is the confirmation that the implementation matches the required product state.

## Working with FRG

As a Developer, you use FRG to:

- understand why a change is needed;
- distinguish product requirements from implementation tasks;
- see dependencies affecting your work;
- provide evidence that your changes satisfy expectations.

FRG keeps implementation decisions separate from product intent:

> Requirements describe what the product must become. Developers decide how to build it.