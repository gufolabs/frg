# Analyst Guide

## Who is Analyst

Analyst transforms product goals into a structured graph of requirements.

The Analyst takes high-level product expectations and decomposes them into smaller, precise, and verifiable requirements.

The Analyst is responsible for understanding:

- what properties the system must have;
- how requirements depend on each other;
- what conditions are necessary for requirements to be satisfied.

The Analyst does not define implementation tasks. The goal is not to describe how the system will be built, but to describe what must be true when the product is complete.

## Requirement

For Analyst, a requirement is a formal statement describing the state that the product must achieve.

A requirement is not a task.

A task describes an action:

> Implement SNMPv3 support.

A requirement describes the expected result:

> The system must support SNMPv3.

The Analyst transforms complex requirements into a set of smaller requirements that can be independently understood and verified.

Example:

High-level requirement:

> The system must support SNMPv3 with AES-256 encryption.

Possible decomposition:

- The system must support the SNMP protocol.
- The system must support SNMPv3.
- The system must support the AES-256 encryption algorithm.
- The system must allow configuring AES-256 encryption.

Each requirement describes a required property of the system.

The Analyst builds the requirement graph, not the task graph.

Requirement dependencies and task dependencies may overlap, but they are not the same thing.

The requirement graph answers:

> "What must be true to achieve the desired product state?"

The task graph answers:

> "What actions must be performed to make changes?"

FRG keeps these concepts separate.

## Condition

For Analyst, a condition describes dependencies required for a requirement to be satisfied.

Conditions are the mechanism used to build the requirement graph.

A condition may reference:

- another requirement in the same project;
- a requirement from another project through FRG federation;
- an external artifact.

Example:

Requirement:

> The system must support SNMPv3 with AES-256 encryption.

Condition:

> Gufo SNMP v1 must satisfy the requirement for AES-256 support.

In this case, the Analyst does not describe an implementation detail. The Analyst declares a dependency between required states.

Federation allows requirements to cross project boundaries:

- one project declares what it guarantees;
- another project declares that it relies on this guarantee.

## Evidence

For Analyst, evidence describes how satisfaction of a requirement can be demonstrated.

The Analyst determines what evidence would be considered sufficient to prove that a requirement is satisfied.

Examples:

- a set of automated tests;
- a metric with expected values;
- a manual acceptance procedure;
- an external confirmation.

The Analyst does not create all evidence personally.

The Analyst defines what kind of proof is required, while Developers, QA, CI systems, or external projects may produce the actual evidence.

## Working with FRG

As an Analyst, you use FRG to:

- transform product goals into a structured requirement graph;
- separate requirements from implementation tasks;
- identify dependencies between product capabilities;
- define how requirements can be proven;
- connect capabilities provided by different projects through federation.

The main responsibility of the Analyst is to build a clear model of product obligations:

> What must be true, what it depends on, and how we can prove it.