from fastapi import FastAPI
import uvicorn

app = FastAPI()

@app.get('/{text}')
def main(text):
    print("Hello from fastapi-docker-test!")
    return f"Success {text}"

if __name__ == "__main__":
    # IMPORTANT: host must be 0.0.0.0 to be accessible from outside Docker
    uvicorn.run("main:app", host="0.0.0.0", port=8080, reload=True)

