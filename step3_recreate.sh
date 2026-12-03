set -o allexport
source .env
set +o allexport

# recreates the images forcing .env to be reloaded
# but without forcing a full rebuild

# start postgres
docker compose up -d --no-deps edb-jobs-server