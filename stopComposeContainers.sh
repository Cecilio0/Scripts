# Get all compose project names and stop them
docker compose ls -q | xargs -I {} docker compose -p {} stop