FROM ubuntu:24.04

WORKDIR /app
COPY application.sh .
RUN chmod +x application.sh

CMD ["/app/application.sh"]