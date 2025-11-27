FROM ubuntu:24.04

COPY manager.sh /tmp/
ENTRYPOINT ["/tmp/manager.sh"]
CMD ["/bin/bash"]