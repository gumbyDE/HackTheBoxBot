# Use an official Python runtime as a parent image
FROM python:3.14-slim

# Set the working directory in the container
WORKDIR /app

# Copy the requirements file first to leverage Docker cache
COPY requirements.txt .

# Install any needed packages specified in requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application files
COPY bot.py .

# The .env file needs to be provided at runtime (not baked into the image for security)
# The bot expects HACKTHEBOX_TOKEN and DISCORD_TOKEN in .env

# Run the bot when the container launches
CMD ["python", "bot.py"]