---
checks:
- id: missing_required_translations
  description: Missing translations for required languages
  target: 0

- id: orphaned_translations
  description: Translation files without a canonical requirement
  target: 0

- id: translations_with_conditions
  description: Translation files containing conditions in front matter
  target: 0
---
# FRG Translation Compliance

The project **MAY** provide requirement translations.

The canonical requirement language and required translation languages **MUST**
be declared in the FRG configuration.

Example:

```yaml
# .frg.yml
languages:
  canonical: en
  required:
    - ru
    - it
```

The configuration above declares English as the canonical requirement language and Russian and Italian as required translation languages.

If translation languages are declared, the project MUST provide translations for all requirements in every required language.

For example:
```
requirements/
├── frg.md
├── frg.ru.md
└── frg.it.md
```

Requirement translations:
- **MUST** be placed in the same directory as their canonical requirement.
- **MUST** use one of the declared translation language codes as a filename suffix, e.g. `test.ru.md` for `test.md`.

Requirement translations **MUST NOT**:

- Contain conditions in the front matter.
- Exist without a corresponding canonical requirement.