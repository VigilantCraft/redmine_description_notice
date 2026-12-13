# Security Policy

## Supported versions

| Version | Supported          |
|---------|--------------------|
| 1.1.x   | :white_check_mark: |
| < 1.1   | :x:                |

## Reporting a vulnerability

Please do **not** open a public GitHub issue for security reports.

- Use GitHub **Private vulnerability reporting**:
  <https://github.com/SentinelCrafts/redmine_description_notice/security/advisories/new>
- Or contact the maintainer directly (see the repository profile).

You will get an acknowledgement within **7 days** and a status update at
least every 14 days until a fix or a decision is published.

## Scope

This plugin is intentionally small: it injects one stylesheet into the
Redmine page head and renders an admin settings form. There is no database
schema, no controller, no JavaScript and no external network traffic.

Attack surface worth reporting:

* CSS or HTML injection through the settings values (the plugin escapes
  `content:` strings and strips non-color characters from color fields -
  bypasses are in scope),
* unexpected exposure of the notice on pages outside the configured scope.

Anything beyond that (Redmine core or other plugins) belongs to the
respective upstream projects: <https://www.redmine.org/projects/redmine/issues>
and <https://github.com/alphanodes/additionals/issues>.
