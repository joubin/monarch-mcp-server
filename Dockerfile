FROM python:3.12-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first for better caching
COPY requirements.txt pyproject.toml ./

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy source code
COPY src/ src/
COPY login_setup.py ./

# Create directory for session storage
RUN mkdir -p .mm

# Expose the default MCP port (though this is stdio-based)
EXPOSE 8080

# Set the default command to run the MCP server
CMD ["python", "src/monarch_mcp_server/server.py"]