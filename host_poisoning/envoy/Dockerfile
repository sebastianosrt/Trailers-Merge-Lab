FROM envoyproxy/envoy-contrib:v1.32-latest

# Copy the envoy configuration
COPY envoy.yaml /etc/envoy/envoy.yaml

# Add lightweight entrypoint to stage certs with readable perms
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh \
    && mkdir -p /var/cache/envoy && chmod 777 /var/cache/envoy

# Expose ports
EXPOSE 8080 9901

# Use our entrypoint so docker-compose `command:` is forwarded as args.
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["-c", "/etc/envoy/envoy.yaml"]
