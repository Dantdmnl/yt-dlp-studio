# Security policy

## Supported versions

Only the latest release gets fixes. yt-dlp Studio is a prerelease; update before you report.

## Report a vulnerability

Report security problems privately through
[GitHub private vulnerability reporting](https://github.com/Dantdmnl/yt-dlp-studio/security/advisories/new).
Do not open a public issue for them.

Include the version, what an attacker could do, and the steps to reproduce. Never include real
cookies, credentials or personal data; use sample values.

You can expect a first reply within two weeks. Fixed problems are mentioned in the changelog
once a release is available.

## In scope

- Setup and update steps that download and run code, such as the FFmpeg download and its
  checksum check.
- Handling of links, file names, templates and extra arguments that could write outside the
  chosen folders or run unexpected commands.
- Leaks of cookies, paths or other private data into logs, reports or the release zip.

Problems in yt-dlp, spotDL, SpotAPI or FFmpeg themselves belong to those projects.
