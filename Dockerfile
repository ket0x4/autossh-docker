FROM alpine:latest

# Install autossh and standard ssh client
RUN apk add --no-cache autossh openssh-client

WORKDIR /app

# Copy the script and make it executable
COPY run.sh .
RUN chmod +x run.sh

# Run the script on container start
CMD ["./run.sh"]
