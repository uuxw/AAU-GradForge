from fastapi import FastAPI

from .routers import auth, rbac_test

app = FastAPI()

app.include_router(auth.router)
app.include_router(rbac_test.router)


@app.get("/")
def root():
    return {"message": "GradForge backend is running"}