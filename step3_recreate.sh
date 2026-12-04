set -o allexport
source .env
set +o allexport

eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
ssh-add -l

# recreates the images forcing .env to be reloaded
# but without forcing a full rebuild

# start postgres
docker compose up -d --no-deps edb-jobs-service
docker compose up -d --no-deps edb-jobs-test-worker
docker compose up -d --no-deps edb-jobs-crispr-worker
