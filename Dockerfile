FROM registry.suse.com/bci/bci-minimal:16.0

RUN zypper --non-interactive refresh && \
    zypper --non-interactive install salt-minion && \
    zypper clean --all

ENV SALT_MINION_ID=my-minion
ENV SALT_MASTER=master.example.com

RUN cat > /docker-entrypoint.sh <<'EOF'
#!/bin/sh
set -e
cat > /etc/salt/minion <<'EOF2'
id: ${SALT_MINION_ID}
master: ${SALT_MASTER}
EOF2
exec "$@"
EOF
RUN chmod +x /docker-entrypoint.sh

ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["salt-minion", "-l", "info"]
