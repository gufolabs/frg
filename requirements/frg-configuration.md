---
checks:
- id: has_config_file
  description: .frg.yml present
- id: has_requirements_key
  description: config file has `requirements` key
- id: has_requirements_directory
  description: config file's `requirements` refers to existing directory
- id: has_entrypoints_key
  description: config file has `entrypoints` key
- id: entrypoint_refers_requirement
  description: entrypoint keys refers existing requirements
  target: max
---
# FRG Configuration Compliance

The project **MUST** have `.frg.yml` in the project's root folder.

`.frg.yml` **MUST** have:

- `requirements` key of a string type
- `requirements` key must refer to the project's directory.
- `entrypoints` key of a list type
- `entrypoints` key must refer to one or more requirements in `${requirements}` folder, stripping `.md` prefix

Refer to [FRG config reference][config-reference] for details.

[config-reference]: https://docs.gufolabs.com/frg/config-reference.html 