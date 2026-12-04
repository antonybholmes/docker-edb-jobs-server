FROM golang:1.27.4-trixie AS build-stage

# RUN apk update
# RUN apk add -U --no-cache ca-certificates && update-ca-certificates

WORKDIR /app

RUN apt-get update && apt-get install -y openssh-client

# so we can use ssh-keyscan to add github.com to known_hosts
# and download without prompting for host key verification
RUN mkdir -p /root/.ssh && \
    ssh-keyscan github.com >> /root/.ssh/known_hosts

# ADD src/go-edbmailserver/ go-edbmailserver/
# ADD src/go-web/ go-web/
# ADD src/go-sys/ go-sys/
# ADD src/go-mailserver/ go-mailserver/

# get the repositories we need
RUN --mount=type=ssh \
git clone git@github.com:antonybholmes/go-edb-jobs-service.git && \
git clone git@github.com:antonybholmes/go-users.git && \
git clone git@github.com:antonybholmes/go-web.git && \
git clone git@github.com:antonybholmes/go-mail.git && \
git clone git@github.com:antonybholmes/go-jobs.git && \
git clone git@github.com:antonybholmes/go-sys.git

WORKDIR /app/go-edb-jobs-service

RUN go mod tidy

# build statically so runs without dependencies
RUN CGO_ENABLED=1 GOGC=20 GOMAXPROCS=2 GOOS=linux BUILD=production APP_ENV=production go build --tags "fts5" -o edb-jobs-service

# move app into smaller alpine image
FROM debian:trixie-slim AS release-stage

WORKDIR /app

# need to copy certs for some reason as go email doesn't work without them
# https://stackoverflow.com/questions/52969195/docker-container-running-golang-http-client-getting-error-certificate-signed-by
COPY --from=build-stage /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/

COPY --from=build-stage /app/go-edb-jobs-service/edb-jobs-service edb-jobs-service

# aux files needed by app
COPY --from=build-stage /app/go-edb-jobs-service/config.yaml ./config.yaml
#COPY --from=build-stage /app/go-edb-jobs-service/scripts/ ./scripts/
# COPY --from=build-stage /app/consts.env consts.env
COPY --from=build-stage /app/go-edb-jobs-service/version.json version.json

# install python
# RUN apt-get update && apt-get install -y --no-install-recommends \
#     python3 \
#     python3-pip \
#     python3-venv \
#     && rm -rf /var/lib/apt/lists/*

# # symlink python3 to python
# RUN ln -s /usr/bin/python3 /usr/bin/python

#alias pip3 to pip
# RUN ln -s /usr/bin/pip3 /usr/bin/pip

# Create virtual env for test script
# RUN python -m venv /opt/virtualenvs/test
# RUN /opt/virtualenvs/test/bin/pip install --no-cache-dir -r ./scripts/jobs/test/requirements.txt

# # Create virtual env for crispr script
# RUN python -m venv /opt/virtualenvs/crispr
# RUN /opt/virtualenvs/crispr/bin/pip install --no-cache-dir -r ./scripts/jobs/crispr/requirements.txt


# ENV BUILD=production
# ENV APP_ENV=production
CMD ["./edb-jobs-service"]
