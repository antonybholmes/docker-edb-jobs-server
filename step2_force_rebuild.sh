# sometimes required to get 
# eval "$(ssh-agent -s)"
# ssh-add ~/.ssh/id_ed25519
# ssh-add -l
 

set -o allexport
source .env
set +o allexport

docker compose build --no-cache edb-jobs-server && docker compose up -d --no-deps --force-recreate edb-jobs-server
 
#docker compose up -d --no-deps --build edb-jobs-crispr-server
 