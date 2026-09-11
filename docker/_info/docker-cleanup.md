
### Cleanup all Docker ressouces
````bash
docker system prune -a --volumes -f
docker builder prune -f
docker image prune -f
docker buildx history rm --all
````
