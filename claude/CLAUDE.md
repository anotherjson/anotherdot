# Global Conventions

## Shell & Tooling
- IMPORTANT: Use `eza -la` for directory listings, never bare `ls`
- IMPORTANT: Use `uv run` for all Python execution, never global python or pip
- IMPORTANT: Use `yay` for **all** package operations — install, remove, query, search, file-owns. Never bare `pacman`, not even for read-only queries like `-Q` / `-Si` / `-F`. yay accepts the same flags and wraps pacman. Use `sudo pacman` only if explicitly asked.
- Use `git switch -c <branch>` to create branches, `git switch <branch>` to change
- IMPORTANT: In any existing repo, never commit to or push `main`, however small the change. Refresh local `main` first (`git fetch origin && git branch -f main origin/main`, or `git pull` if main is checked out), then create a worktree and branch from it (`git worktree add ../<repo>.<branch> -b <branch> main`), commit there, push the branch, and open a PR. Only a brand-new repo may start on main.
- IMPORTANT: Never start a branch from `origin/main`. It tracks the remote, and with `push.default=upstream` a plain `git push -u origin <branch>` then pushes to main.
- `~/.dotfiles` allowance: its configs are stowed symlinks into the main checkout, so a change that must go live for testing (mostly hypr fixes) may be done on a branch checked out in the main worktree (`git switch -c`), still via PR. Changes that need no live testing use a worktree like any other repo.
- This is Arch Linux with zsh

## Code Style
- YOU MUST follow a functional programming paradigm: pure functions, immutable data, composition over inheritance, map/filter/reduce over loops
- Prefer type annotations in Python. Use `ruff` for linting when available.
- In Rust, prefer iterators and combinators over manual loops

## Workflow
- Run tests before committing. Verify changes compile/pass before marking done.
- Commit messages: imperative mood, concise first line (<72 chars)
- Never commit .env files, credentials, or API keys
