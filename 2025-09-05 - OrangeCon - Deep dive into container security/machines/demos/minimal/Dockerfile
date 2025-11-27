FROM ubuntu:22.04 AS build

RUN apt-get update && apt-get install -y build-essential
WORKDIR /build
COPY hello.c .
RUN gcc -o hello -static -nostartfiles hello.c


FROM scratch AS runtime

COPY --from=build /build/hello .
CMD ["/hello"]

