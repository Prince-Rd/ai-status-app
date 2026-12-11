# AGENTS.md

Rules for AI coding assistants working in this repository.

## Project
- A FastAPI web service in `app/`, with tests in `tests/`.
- Python 3.11 or newer. Dependencies are pinned in `requirements.txt`.

## How to check your work
- Run `python -m pytest -q`. Every test must pass.

## Rules
- Make the smallest change that solves the task.
- Never edit a test to make it pass. Change the app instead.
- Never add secrets, tokens or passwords to any file.
- Do not add a dependency without saying why.

