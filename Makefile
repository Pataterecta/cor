NAME = inception
LOGIN = yookyeoc

COMPOSE = docker compose -p inception -f ./srcs/docker-compose.yml

DATA_DIR = /home/$(LOGIN)/data
WP_DIR = $(DATA_DIR)/wordpress
DB_DIR = $(DATA_DIR)/mariadb

all: up

build:
	mkdir -p secrets
	mkdir -p $(WP_DIR)
	mkdir -p $(DB_DIR)
	$(COMPOSE) build

up:
	mkdir -p $(WP_DIR)
	mkdir -p $(DB_DIR)
	$(COMPOSE) up -d --build

down:
	$(COMPOSE) down
start:
	$(COMPOSE) start
stop:
	$(COMPOSE) stop

restart:
	$(COMPOSE) restart

logs:
	$(COMPOSE) logs -f

ps:
	$(COMPOSE) ps

clean:
	$(COMPOSE) down
fclean:
	$(COMPOSE) down -v --rmi all --remove-orphans
	sudo rm -rf $(WP_DIR)
	sudo rm -rf $(DB_DIR)

re: clean all

.PHONY: build all up down start stop restart logs ps clean fclean re
