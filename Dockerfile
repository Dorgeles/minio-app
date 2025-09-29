FROM minio/minio:latest

# Optional: Set a working directory
WORKDIR /mnt/minio-data

# Expose MinIO ports
EXPOSE 9000
EXPOSE 9001

# Set default command (9000 = S3 API, 9001 = Web Console)
CMD ["server", "/data", "--console-address", ":9001"]
