FROM envoyproxy/envoy-contrib:v1.32-latest

# Copy the envoy configuration
COPY envoy.yaml /etc/envoy/envoy.yaml

# Create cache directory
RUN mkdir -p /var/cache/envoy && chmod 777 /var/cache/envoy

# Expose ports
EXPOSE 8080 9901

# Run envoy
CMD ["/usr/local/bin/envoy", "-c", "/etc/envoy/envoy.yaml"]
