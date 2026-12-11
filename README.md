# TaskTracker API

A small REST service that manages a to-do list. It is the running project of
**SWE 3402 — DevOps Laboratory** (SEAS): across the eight practical works it
grows from this skeleton into a tested, containerised, continuously deployed
and monitored service.

## Team

| Role | Name | GitHub |
|---|---|---|
| Partner A | *your name* | `@your-handle` |
| Partner B | *your name* | `@your-handle` |

## Requirements

Ubuntu 22.04+ (native or WSL2), Python 3.12, `make`, Git, Docker Engine.
Run `scripts/check_toolbox.sh` to verify your toolbox.

## Install and run

```bash
./setup.sh              # create .venv and install the dependencies
make install            # the same, plus the development dependencies
make run                # start the development server on :5000
```

```bash
curl -s localhost:5000/health
curl -s -X POST localhost:5000/tasks \
     -H 'Content-Type: application/json' -d '{"title":"write TP1 report"}'
curl -s localhost:5000/tasks
curl -s -X PATCH localhost:5000/tasks/1/complete
```

## Make targets

| Target | What it does |
|---|---|
| `make help` | list the targets |
| `make install` | create `.venv`, install runtime and development dependencies |
| `make run` | start the development server |
| `make test` | run the test suite (from TP3) |
| `make lint` | ruff and black in check mode (from TP3) |
| `make format` | rewrite the files to the house style (from TP3) |
| `make clean` | remove the virtual environment and the caches |

## API

| Method | Path | Description |
|---|---|---|
| `GET` | `/health` | status and version |
| `GET` | `/tasks` | list all tasks |
| `POST` | `/tasks` | create a task (`{"title": "..."}`) |
| `PATCH` | `/tasks/<id>/complete` | mark a task as done |

## Layout

```
app/           the Flask application (factory + blueprints)
tests/         the test suite (from TP3)
scripts/       helper scripts
docs/reports/  your lab reports, one Markdown file per TP
```

## Licence

Coursework. Not for production use.
