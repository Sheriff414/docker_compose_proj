# Dockerized Python Flask Web Application

A lightweight, production-ready starter project that runs a Python Flask web server inside a Docker container using Docker Compose.

## 🚀 Features

*   **Python 3.11-slim**: Uses a minimal official base image for fast builds and small sizes.
*   **Docker Compose**: Simplifies container management with a single configuration file.
*   **Live Reloading (Volumes)**: Mounts your local directory so code changes apply immediately without rebuilding the container.
*   **Zero Local Dependencies**: No need to install Python or Pip on your host machine.

---

## 📂 Project Structure

```text
MY_PYTHON_PROJECT/
├── docker-compose.yml   # Docker orchestration configuration
├── Dockerfile           # Python environment instructions
├── app.py               # Main Flask application logic
└── README.md            # Project documentation
```

---

## 🛠️ Prerequisites

Before running this project, ensure you have the following installed on your machine:
*   [Docker Desktop](https://docker.com)
*   [Visual Studio Code](https://visualstudio.com) (or your preferred code editor)

---

## 🏁 Getting Started

### 1. Build and Start the Container

Open your terminal in the project directory and run the following command:

```bash
docker compose up --build
```

*The `--build` flag ensures Docker updates your dependencies if any changes were made to the Dockerfile.*

### 2. Access the Application

Once the terminal shows that the server is running, open your web browser and navigate to:

👉 **[http://localhost:5000](http://localhost:5000)**

You should see a JSON response confirming the application is active:
```json
{
  "message": "Hello from your Dockerized Python application!",
  "status": "success",
  "timestamp": "2026-06-04T15:20:00"
}
```

---

## 🛑 Stopping the Application

To shut down the web server and stop the container, press `Ctrl + C` in your terminal window. 

Alternatively, you can run this command from another terminal window in the same folder:

```bash
docker compose down
```

---

## 💡 Development Tips

*   **Adding Packages:** If you want to use more Python packages (like `requests` or `pandas`), update your `Dockerfile` line to include them:
    ```dockerfile
    RUN pip install --no-cache-dir flask requests pandas
    ```
    *Note: Remember to run `docker compose up --build` after updating the Dockerfile.*
