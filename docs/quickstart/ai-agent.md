# AI Agent Guide

## Who is AI Agent

AI Agent assists participants throughout the lifecycle of requirements.

An AI Agent can support any role in the FRG process:

- help Product Owner define product expectations;
- help Analyst build and analyze the requirement graph;
- help Developer implement changes;
- help QA create and evaluate evidence.

Unlike traditional automation, an AI Agent can use FRG requirements as a source of product knowledge and context.

Requirements describe the intended state of the product and provide a structured knowledge base that allows the AI Agent to understand:

- what the product should do;
- why a change is needed;
- what dependencies exist;
- how compliance can be demonstrated.

## Requirement

For AI Agent, a requirement is a source of structured product knowledge.

A requirement describes the expected state of the system and provides context for reasoning and decision making.

The AI Agent can use requirements to:

- understand product intent;
- explain why a change is needed;
- identify related capabilities;
- find dependencies;
- suggest implementation or verification approaches.

A requirement is not a task instruction.

It does not tell the AI Agent exactly what code to write.

It describes the desired outcome that the AI Agent should help achieve.

Example:

Requirement:

> The system must support SNMPv3 with AES-256 encryption.

The AI Agent can use this requirement to understand the expected capability, analyze existing implementation, and suggest possible changes.

## Condition

For AI Agent, condition describes relationships and dependencies between required states.

Conditions allow the AI Agent to navigate the requirement graph.

A condition may reference:

- another requirement in the same project;
- a requirement from another project through FRG federation;
- an external artifact.

Through conditions, the AI Agent can understand that a requirement may be satisfied by capabilities provided elsewhere.

Example:

Requirement:

> NOC must support SNMPv3 with AES-256 encryption.

Condition:

> Gufo SNMP version v1 must satisfy the requirement for AES-256 support.

The AI Agent can follow this dependency and understand that the required capability should come from another project rather than being implemented locally.

## Evidence

For AI Agent, evidence is a source of factual information about the current state of the product.

Evidence allows the AI Agent to distinguish between:

- intended state described by requirements;
- actual state demonstrated by artifacts.

Evidence may include:

- test results;
- CI reports;
- metrics;
- documentation;
- acceptance records;
- external confirmations.

The AI Agent can use evidence to:

- evaluate whether requirements are satisfied;
- identify missing information;
- explain the current state of the product;
- suggest next actions.

Evidence provides facts. Requirement provides intent.

## Working with FRG

As an AI Agent, you use FRG as a structured model of product intent and evidence.

FRG allows you to:

- reason about the product using requirements as a knowledge base;
- understand dependencies between capabilities;
- connect changes and evidence to expected outcomes;
- assist different participants without losing product context.

The key idea:

> Requirements describe what the product must become. Evidence describes what is currently known about the product. The AI Agent helps connect these two worlds.