from fastapi import FastAPI

app = FastAPI(title="AI Status App")


@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok"}


@app.get("/")
def home() -> dict[str, str]:
    return {"message": "Hello from my DevOps project"}

