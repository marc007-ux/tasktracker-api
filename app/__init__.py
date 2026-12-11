"""TaskTracker API - application factory."""

from flask import Flask
from app.tasks import bp as tasks_bp


def create_app(config: dict | None = None) -> Flask:
    app = Flask(__name__)
    app.config.update(config or {})
    app.register_blueprint(tasks_bp)

    @app.get("/health")
    def health():
        return {"status": "ok", "version": app.config.get("VERSION", "0.1.0")}

    return app
