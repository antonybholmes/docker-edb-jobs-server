# sometimes required to get 
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
ssh-add -l
 

set -o allexport
source .env
set +o allexport

docker compose build --no-cache edb-jobs-service && docker compose up -d --no-deps --force-recreate edb-jobs-service
docker compose build --no-cache edb-jobs-test-worker && docker compose up -d --no-deps --force-recreate edb-jobs-test-worker
docker compose build --no-cache edb-jobs-crispr-worker && docker compose up -d --no-deps --force-recreate edb-jobs-crispr-worker
#docker compose up -d --no-deps --build edb-jobs-crispr-server
 