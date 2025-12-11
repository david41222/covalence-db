FROM alpine:latest

RUN echo 'http://dl-cdn.alpinelinux.org/alpine/v3.9/main' >> /etc/apk/repositories
RUN echo 'http://dl-cdn.alpinelinux.org/alpine/v3.9/community' >> /etc/apk/repositories

RUN apk update
RUN apk upgrade
RUN apk add -v --no-cache mongodb

VOLUME ["/data/db"]
EXPOSE 27017 28017
EXPOSE 27018 28018
EXPOSE 27019 28019

COPY ./entrypoint.sh /root
RUN chmod +x /root/entrypoint.sh
ENTRYPOINT [ "/root/entrypoint.sh" ]
CMD [ "mongod", "--bind_ip", "0.0.0.0" ]
