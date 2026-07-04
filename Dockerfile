FROM alpine:latest
RUN apk update && apk add --no-cache ttyd bash sudo curl wget git openssh-client
WORKDIR /root
ENV SHELL=/bin/bash
EXPOSE 8080
CMD ["sh", "-c", "ttyd -p ${PORT:-8080} -W bash"]
