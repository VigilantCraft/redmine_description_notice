# Redmine Description Notice

This Redmine plugin shows a configurable compliance notice **above and below
every formatted-text (description) editor block** - for example:

> **System Approved for Unclassified Data Only**

It covers the same places where users type formatted text: the issue
description (new and edit form), wiki pages, news, forum messages and
comments.

Redmine Description Notice is compatible and tested with **Redmine 7.0**
(built and tested on 7.0.4) and **Ruby 4.0**; the code itself is plain Ruby
compatible with Ruby 3.2 and newer.

## Features

- Red warning above **and** below every formatted-text editor block
- Works on new and edit issue forms, wiki pages, news, forum messages and comments
- Configurable: top text, bottom text, text color, background color
- Scope switch: all editors, or issue forms only
- Admin UI under *Administration -> Plugins -> Description Notice -> Configure*
- Zero dependencies: no database migration, no gems, no JavaScript

## How it works

Redmine 7 builds the editor DOM **client-side**: `jstoolbar.js` wraps every
`.wiki-edit` textarea into a `.jstBlock` container (with `.jstTabs` and
`.jstEditor`). The plugin injects a single stylesheet via the
`view_layouts_base_html_head` hook that uses `.jstBlock::before` and
`.jstBlock::after` to place the notice above and below that container - the
same trick that worked in Redmine 4, packaged as a Zeitwerk-compliant plugin
and re-verified against the Redmine 7.0.4 editor.

Because the stylesheet only targets `.jstBlock`, the notice follows the
editor wherever Redmine renders it and disappears when an editor is not
initialized.

## Install

1. Copy the plugin directory to `<redmine>/plugins/redmine_description_notice/`.
2. Restart Redmine.
3. A database migration is not needed.

## Configure

Open *Administration -> Plugins -> Description Notice -> Configure*:

| Setting | Meaning |
| :--- | :--- |
| **Enable notice** | Master switch |
| **Text above the description block** | Shown before the editor; leave blank to hide |
| **Text below the description block** | Shown after the editor; leave blank to hide |
| **Text color** | Hex value (e.g. `#cc0000`) or CSS color name |
| **Background color** | Optional highlight behind the notice |
| **Where to show the notice** | All editors, or issue forms only |

All texts are escaped before they are placed into the stylesheet, so the
settings form is safe for any input.

## Upgrade

Replace the plugin directory with the new version and restart Redmine.
Settings are preserved.

## Uninstall

Remove the plugin directory and restart Redmine. No database changes to
roll back.

## Contribute

Pull requests are welcome - the plugin is intentionally small, so please
keep changes KISS. Bug reports and feature ideas go to
[GitHub Issues](https://github.com/SentinelCrafts/redmine_description_notice/issues).

## Security

See [SECURITY.md](SECURITY.md) for how to report vulnerabilities.

## License

Redmine Description Notice is licensed under the
[Apache License, Version 2.0](LICENSE).
