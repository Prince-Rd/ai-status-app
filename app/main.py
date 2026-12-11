from fastapi import FastAPI

app = FastAPI(title="AI Status App")


@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok"}


@app.get("/version")
def version() -> dict[str, str]:
    return {"version": "0.1.0"}


@app.get("/")
def home() -> dict[str, str]:
    return {"message": "Hello from my DevOps project"}

