# Use the official lightweight Python image
FROM python:3.11-slim

# Set the working directory inside the container
WORKDIR /app

# Install Flask directly via pip inside the container
RUN pip install --no-cache-dir flask

# Copy your application code into the container
COPY . .

# Expose the application port
EXPOSE 5000

# Run the app
CMD ["python", "app.py"]
