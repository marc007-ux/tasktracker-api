"""In-memory task store and REST endpoints (PostgreSQL comes in TP5)."""

from itertools import count

from flask import Blueprint, abort, jsonify, request

bp = Blueprint("tasks", __name__, url_prefix="/tasks")
_tasks: dict[int, dict] = {}
_ids = count(1)


@bp.get("")
def list_tasks():
    return jsonify(list(_tasks.values()))


@bp.post("")
def create_task():
    payload = request.get_json(silent=True) or {}
    title = str(payload.get("title", "")).strip()
    if not title:
        abort(400, description="title is required")
    task = {"id": next(_ids), "title": title, "done": False}
    _tasks[task["id"]] = task
    return jsonify(task), 201


@bp.patch("/<int:task_id>/complete")
def complete_task(task_id: int):
    task = _tasks.get(task_id) or abort(404)
    task["done"] = True
    return jsonify(task)
