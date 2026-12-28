# Ocre documentation website

[![Publish](https://github.com/project-ocre/project-ocre.github.io/actions/workflows/publish.yml/badge.svg)](https://github.com/project-ocre/project-ocre.github.io/actions/workflows/publish.yml)

This repository publishes <https://docs.project-ocre.org/>. It has no documentation of its own: the pages are in the directory [`docs`](https://github.com/project-ocre/ocre-runtime/tree/main/docs) of `ocre-runtime`, next to the code that they describe.

**To change a page, open a pull request in [ocre-runtime](https://github.com/project-ocre/ocre-runtime).**

## How it works

The [workflow](.github/workflows/publish.yml) builds the documentation of the branch `main` of `ocre-runtime`, and publishes it. It runs when something changes here, and when somebody starts it: in "Actions", "Publish", "Run workflow". <https://docs.project-ocre.org/main/commit.txt> has the commit of `ocre-runtime` that is on the website.

| File | What it is for |
|------|----------------|
| `build.sh` | Builds the website |
| `redirects.txt` | The addresses of the old documentation, and the page that has this now |
| `404.html` | For all the other addresses that do not exist |

Each version of the documentation is in a directory with its name. For now, there is only `main`, and the start page goes there. So the addresses stay the same when there is also one for each release.

## Build it on your computer

Install the tools for the [documentation of ocre-runtime](https://github.com/project-ocre/ocre-runtime/blob/main/docs/contributing/RenderDocs.md). Then:

```sh
git clone https://github.com/project-ocre/ocre-runtime.git
./build.sh ocre-runtime site
python3 -m http.server -d site
```

Open <http://localhost:8000/>.

## Contact

If you have any questions, [ask us on Slack](https://lfedge.slack.com/archives/C07F190CC3X), or open an issue.
