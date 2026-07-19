# QA Guide

## Who is QA

QA verifies that the product satisfies its requirements.

QA is responsible for providing objective confirmation that the implemented product state corresponds to the expected state described by requirements.

QA does not define requirements and does not decide how the product is implemented.

The main responsibility of QA is:

> "To provide reliable evidence that the requirement is satisfied."

---

# Requirement

For QA, a requirement is the definition of the expected product behavior or state that must be verified.

A requirement is not a test case.

A test case describes how verification is performed:

> Verify that SNMPv3 connection works with AES-256 encryption.

A requirement describes what must be true:

> The system must support SNMPv3 with AES-256 encryption.

The same requirement may have multiple forms of verification.

QA uses requirements to understand:

- what needs to be verified;
- what behavior is expected;
- what conditions affect the verification.

## Condition

For QA, condition describes what must be true before a requirement can be considered satisfied.

Conditions help QA understand the complete context of verification.

A condition may reference:

- another requirement in the same project;
- a requirement from another project through FRG federation;
- an external artifact.

Example:

Requirement:

> NOC must support SNMPv3 with AES-256 encryption.

Condition:

> Gufo SNMP version v1 must satisfy the requirement for AES-256 support.

In this case, QA understands that verification of the final product depends on the state of another component.

Conditions help define the scope of verification without becoming test scenarios themselves.

## Evidence

For QA, evidence is the primary result of verification.

Evidence is an artifact that objectively demonstrates whether a requirement is satisfied.

Evidence may be:

- automated test results;
- CI pipeline reports;
- performance measurements;
- security audit results;
- manual acceptance protocols.

QA is responsible for ensuring that evidence is:

- relevant to the requirement;
- sufficient to demonstrate compliance;
- reproducible when possible.

Evidence describes the result of verification, not the verification process itself.

## Working with FRG

As QA, you use FRG to:

- understand what product properties must be verified;
- define acceptable forms of evidence;
- confirm that implementation satisfies requirements;
- maintain a clear connection between product expectations and verification results.

FRG changes the focus of verification:

> QA does not only test tasks. QA confirms that the product satisfies its requirements.