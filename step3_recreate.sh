set -o allexport
source .env
set +o allexport

# recreates the images forcing .env to be reloaded
# but without forcing a full rebuild

# start postgres
docker compose up -d --no-deps edb-db
#docker compose up -d --no-deps pgadmin4
docker compose up -d --no-deps edb-mail-server
 