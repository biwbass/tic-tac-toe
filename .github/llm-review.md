# Notes for the LLM reviewer

The reviewer ([biwbass/llm-reviewer](https://github.com/biwbass/llm-reviewer))
reads this file from the base branch.

## How this repo works

- A small tic-tac-toe game in React 19, built with Create React App
  (`react-scripts`). `npm start` runs it locally, `npm run build` writes the
  static site to `build/`.
- The `Dockerfile` builds that site with Node 20 and serves it from nginx;
  `nginx.conf` falls back to `index.html` so client-side routes work.
- `package-lock.json` is generated; the reviewer skips it.

## The reviewer's own workflow

- `.github/workflows/llm-review.yml` calls a reusable workflow in
  `biwbass/llm-reviewer`, which isn't in this repo.
- It needs no `secrets:` block: the router key and the review App's
  credential are in the runner's environment.
- It already skips drafts and PRs from forks.

## What's worth a comment

- Game logic bugs: wrong winner, moves after the game ends, broken history.
- React mistakes that cause wrong renders or state mutation.
- A secret, key or token committed in any form.
