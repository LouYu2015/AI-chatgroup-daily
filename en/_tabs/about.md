---
layout: page
title: About
icon: fas fa-info-circle
order: 5
---

## About this site

This site publishes daily highlights from a WeChat group focused on AI technology, anonymized before release. It is the English edition of the [Chinese site]({{ site.i18n.alt_baseurl }}/){: hreflang="zh-CN" }; the posts and wiki pages are translated from the Chinese originals.

Each daily digest is compiled by AI (Claude Opus) from that day's chat log. It keeps the substantive technical discussions, tool recommendations and exchanges about methods, and filters out small talk and private matters.

## Privacy

Members' messages go through three levels of privacy handling:

- **Opt-out (not shown)**: after a member sends `/optout`, all of their messages are removed from the public edition.
- **Anonymous by default**: every member appears under a stable pseudonym (for example "沉稳的大象07", roughly "Calm Elephant 07"); real nicknames are never shown.
- **Public alias**: a member can set a personal alias with the `/alias <name>` command, and that name is shown in the public edition.

## Commands

Send the following commands in the WeChat group (each on its own line):

| Command | Description |
|---------|-------------|
| `/alias <name>` | Set a public alias. At most 6 Chinese characters or 12 Latin characters (Chinese characters, Japanese kana and Korean count as 2, everything else as 1; they can be mixed). Allowed: Chinese, Japanese kana, Korean, Latin letters, digits and `_` `-` `·`; no spaces. First come, first served; reserved words and other members' default pseudonyms can't be used. |
| `/alias` | Clear your alias and go back to your default pseudonym. A released name can't be taken by anyone else for 30 days. |
| `/optout` | Leave the public edition. Your later messages are removed from it entirely. |
| `/optin` | Rejoin the public edition (digests already published are not filled back in). |

Put the command at the start of a message (for example `/alias Ming`); anything after it on the same line is ignored. Commands get no immediate reply: they take effect in the next daily digest, which also announces the results.

## License

The content of this site is shared under the [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/deed.en) license.
