FROM python:3.9

WORKDIR /app

# Install system dependencies for dlib, face-recognition, OpenCV, SQLite
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    libopenblas-dev \
    liblapack-dev \
    libx11-dev \
    libgtk-3-dev \
    libboost-python-dev \
    sqlite3 \
    && rm -rf /var/lib/apt/lists/*

# Install pip dependencies separately for debugging
RUN pip install --no-cache-dir Flask==3.0.0 \
    Flask-SQLAlchemy==3.1.1 \
    Flask-WTF==1.2.1 \
    numpy==1.26.0

# Install dlib & face-recognition
RUN pip install --no-cache-dir face-recognition

# Install opencv-python last (since it's big)
RUN pip install --no-cache-dir opencv-python==4.8.1.78

# Copy project files
COPY . .

# Create media directory
RUN mkdir -p media

EXPOSE 8000

ENV FLASK_APP=app.py
ENV FLASK_RUN_HOST=0.0.0.0
ENV FLASK_RUN_PORT=8000

CMD ["flask", "run"]
