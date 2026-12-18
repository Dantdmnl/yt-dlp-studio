# Contributing

Thanks for helping improve yt-dlp Studio.

## Report a problem

Open an [issue](https://github.com/Dantdmnl/yt-dlp-studio/issues) and follow
[Report a bug](docs/troubleshooting.md#report-a-bug). Remove personal paths and private links
first, and never attach cookies, settings, download archives or media.

Report security problems privately; see [SECURITY.md](SECURITY.md).

Problems with a site that yt-dlp cannot download usually belong to
[yt-dlp](https://github.com/yt-dlp/yt-dlp/issues), and wrong Spotify matches to
[spotDL](https://github.com/spotDL/spotify-downloader/issues). Check those first.

## Change the code or documentation

1. Read [Development](docs/development.md) to set up the environment and run the checks.
2. Keep the change focused, add tests for new behaviour, and update the documentation page that
   describes it.
3. Add a line under `## Unreleased` in [CHANGELOG.md](CHANGELOG.md) for anything users notice.
4. Run the checks and open a pull request that explains what changed and why.

Tests and examples use fictional or freely licensed material only. Do not add links to
copyrighted media, and do not add features whose main purpose is to get around a platform's
access controls or paywalls.

By contributing, you agree that your contribution is licensed under the [MIT License](LICENSE).
