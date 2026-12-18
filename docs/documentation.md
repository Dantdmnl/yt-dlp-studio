# Documentation website

The website is built with [Zensical](https://zensical.org/) from the Markdown in `docs/`, so the
pages also read well on GitHub and in the release zip. The generated site is not committed.

## Preview locally

From the repository root in PowerShell, in a separate environment so the app's `.venv` stays
clean:

```powershell
python -m venv build\docs-venv
build\docs-venv\Scripts\python.exe -m pip install -r requirements-docs.txt
build\docs-venv\Scripts\zensical.exe serve
```

Open the address Zensical prints and stop it with `Ctrl+C`. To make the same strict build as CI:

```powershell
build\docs-venv\Scripts\zensical.exe build --clean --strict
```

The built site goes to `build/site`, which Git ignores.

## Publish on GitHub Pages

`.github/workflows/docs.yml` builds the site for every change to `docs/`, and publishes it from
`main` once publishing is switched on:

1. In the repository, open **Settings > Pages** and choose **GitHub Actions** as the source.
2. Under **Settings > Secrets and variables > Actions > Variables**, add `DOCS_PUBLISH_ENABLED`
   with the value `true`.
3. Run **Actions > Documentation > Run workflow** on `main`, or push a docs change.

The site is published at `https://dantdmnl.github.io/yt-dlp-studio/`. Update `site_url` in
`zensical.toml` if the repository name changes. Pull requests only build and validate.

## Writing

- Write for the person doing the task: what they want, the steps, and how to check the result.
- Use the button and option names exactly as the app shows them, in bold.
- Use sample paths such as `D:\Music` and `\\NAS\Media\Music`, never your own folders or links
  to real copyrighted media.
- Keep legal text in [Disclaimer and legal notice](disclaimer.md) and link to it, instead of
  repeating it on other pages.
- Check every statement against the code; the tests are the best source for edge cases.
- Screenshots go in `docs/assets/`; see [Development](development.md#setup-and-checks).
- Add a new page to `nav` in `zensical.toml`; a test checks that every page is listed. The
  strict build fails on broken links and anchors.
- Links to files outside `docs/`, such as the changelog, use their full GitHub URL, because the
  website only contains `docs/`.
