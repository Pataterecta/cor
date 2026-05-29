### Prerequisites<br>
: install Docker and Docker Compose<br>
prepare VirtualBox<br>
A valid domain entry is added to /etc/hots<br>
Enough disk space for Docker volumes and MariaDB data<br>
install Git<br>
<br> 
### configuration files<br>
: docker-compose.yml, .env, Dockerfile, init.sh, .cnf or .conf file<br>
<br>
### Secrets<br>
: MariaDB root and user password<br>
WordPress admin and user password<br>
<br>
### Makefile commands<br>
: make or make all : Build and start all containers<br>
make build: Build Docker images<br>
make up : Start containers<br> 
make down : Stop and remove containers<br>
make logs : Show container logs<br>
make ps : Show container status<br>
make clean : Stop containers 
make fclean : Remove containers images volumes and data, for the clean state to reset<br>
make re: Rebuild everything<br>
<br>
### Docker Commands<br>
:docker compose ps<br>
docker compose logs<br>
docker volume ls<br>
docker network ls<br>
docker compose down -v<br>

### Where the project data is stored<br>
: data is stored under /home/yookyeoc/data/ separately in /home/yookyeoc/data/mariadb and /home/yookyeoc/data/wordpress<br> 

### and how it persists<br>
: Bind mount is used to store persistent data on the host machine under folders mentionned on the former section.<br>
Data is only removed when running make fclean<br>
