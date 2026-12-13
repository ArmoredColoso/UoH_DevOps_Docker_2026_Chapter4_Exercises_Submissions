# Start from Docker image as base
FROM docker:25.0.5-git

# Define the working directory
WORKDIR /usr/src/app

# Copy the script into the container
COPY builder.sh .

# Give execution permissions to the script
RUN chmod +x builder.sh

# Execute the script at the start of the container
ENTRYPOINT ["./builder.sh"]
