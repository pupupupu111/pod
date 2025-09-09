FROM ubuntu:22.04

# Install sudo
RUN apt-get update && \
    apt-get install -y sudo && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Create a non-root user within allowed UID range
RUN useradd -m -u 1010200001 terrariauser && \
    echo "terrariauser ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/terrariauser

# Switch to the non-root user
USER terrariauser

CMD ["bash"]
