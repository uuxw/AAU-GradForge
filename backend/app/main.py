from fastapi import FastAPI

app = FastAPI()


@app.get("/")
def hello():
    return {"message": "GradForge backend is running"}