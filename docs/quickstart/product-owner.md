# Product Owner Guide

## Who is Product Owner

Product Owner defines the direction of product development and creates requirements that describe what the product must achieve.

Product Owner is responsible for the meaning and value of requirements.

A requirement may come from different sources:
- customer expectations;
- business needs;
- market demands;
- regulatory requirements;
- internal product vision.

FRG does not describe how the product will be built. It describes what the product must become.

## Requirement

For Product Owner, a requirement is a formal statement of what the product must provide.

Requirement answers the question:

> "What property or capability must the product have?"

A requirement describes the expected state of the product, not a task or implementation approach.

Example:

> The system must support SNMPv3 with AES-256 encryption.

This does not define:
- which component implements it;
- which programming language is used;
- which tasks developers should perform.

It only defines the expected result.

# Condition

For Product Owner, a condition describes what must be true for a requirement to be considered satisfied.

Conditions allow requirements to be connected into a dependency graph.

A condition may be:

- satisfied by the same project;
- satisfied by another project through FRG federation;
- satisfied by an external artifact.

For example:

A requirement:

> NOC must support SNMPv3 with AES-256 encryption.

may depend on:

> Gufo SNMP must provide AES-256 support.

In this case, NOC does not implement this capability itself. Instead, it explicitly declares that its requirement depends on another project's requirement.

This creates a contract:

- the external project declares that it satisfies its requirement;
- the consuming project relies on this declaration;
- the dependency remains visible and traceable.

## Evidence

For Product Owner, evidence is the proof that the product satisfies a requirement.

Evidence is similar to acceptance testing: it confirms compliance of a particular product version at a particular point in time.

Evidence answers the question:

> "Why can we say that this requirement is satisfied?"

Evidence may be:

- automated test results;
- CI reports;
- metrics;
- manual acceptance records;
- external project confirmations.

Requirement describes what must exist.

Evidence demonstrates that it actually exists.

# Working with FRG

As a Product Owner, you use FRG to:

- describe product expectations as requirements;
- see how large goals are decomposed into smaller requirements;
- understand which parts are provided by your project and which come from external dependencies;
- track whether the product continues to satisfy its commitments.

FRG allows you to separate product intent from implementation details while keeping a clear chain from business expectation to technical evidence.