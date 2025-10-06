FROM ubuntu
LABEL maintainer="Jalal Haidar <jalal99.dev@gmail.com>"
USER root
COPY ./server.bash /

RUN chmod 755 /server.bash
RUN apt -y update
RUN apt -y install curl bash python3
USER nobody
ENTRYPOINT [ "/server.bash" ]