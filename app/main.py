from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def root():
    return {"message": "Hello from FastAPI running on Nomad"}

@app.get("/health")
def health():
    return {"status": "ok"}
