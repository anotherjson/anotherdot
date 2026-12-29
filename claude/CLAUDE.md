# Global Conventions

## Shell & Tooling
- IMPORTANT: Use `eza -la` for directory listings, never bare `ls`
- IMPORTANT: Use `uv run` for all Python execution, never global python or pip
- IMPORTANT: Use `yay` for **all** package operations — install, remove, query, search, file-owns. Never bare `pacman`, not even for read-only queries like `-Q` / `-Si` / `-F`. yay accepts the same flags and wraps pacman. Use `sudo pacman` only if explicitly asked.
- Use `git switch -c <branch>` to create branches, `git switch <branch>` to change
- IMPORTANT: Never commit to or push `main` in an existing repo. Refresh it (`git fetch origin && git branch -f main origin/main`, or `git pull` on main), create a worktree and branch from local `main` (`git worktree add ../<repo>.<branch> -b <branch> main`), commit there, push the branch, open a PR. Only a brand-new repo may start on main.
- IMPORTANT: Never branch from `origin/main`: with `push.default=upstream`, `git push -u origin <branch>` would push to main.
- `~/.dotfiles`: changes that must be live to test (mostly hypr fixes) may use a branch in the main worktree (`git switch -c`), still via PR. Otherwise use a worktree.
- This is Arch Linux with zsh

## Code Style
- YOU MUST follow a functional programming paradigm: pure functions, immutable data, composition over inheritance, map/filter/reduce over loops
- Prefer type annotations in Python. Use `ruff` for linting when available.
- In Rust, prefer iterators and combinators over manual loops

## Workflow
- Run tests before committing. Verify changes compile/pass before marking done.
- Commit messages: imperative mood, concise first line (<72 chars)
- Never commit .env files, credentials, or API keys
