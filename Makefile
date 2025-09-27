# Цвета для вывода
GREEN = \033[1;32m
RED = \033[1;31m
DEFAULT = \033[0m

# Пути
DCF = srcs/docker-compose.yml
DC = docker-compose

.PHONY: all build up down clean fclean destroy re status logs

all: build up

build:
	mkdir -p /home/irozhkov/data/wordpress
	mkdir -p /home/irozhkov/data/mariadb
	mkdir -p /home/irozhkov/data/portainer
	@echo "$(GREEN)Building all containers:$(DEFAULT)"
	$(DC) -f $(DCF) build --parallel

up:
	@echo "$(GREEN)Starting all containers:$(DEFAULT)"
	$(DC) -f $(DCF) up -d

down: 
	@echo "$(GREEN)Stopping all containers:$(DEFAULT)"
	$(DC) -f $(DCF) down

clean:
	@echo "$(GREEN)Cleaning all containers, images, volumes:$(DEFAULT)"
	$(DC) -f $(DCF) down -v --rmi all

fclean:
	$(MAKE) down
	@echo "$(GREEN)Removing volumes and networks:$(DEFAULT)"
	$(DC) -f $(DCF) down -v 
	@echo "$(GREEN)Removing container images:$(DEFAULT)"
	docker system prune -af

destroy:
	@echo "$(RED)Warning: you are about to delete ALL containers, images, volumes and networks$(DEFAULT)"
	@read -p "Continue? [y/N]: " confirm; \
	if [ "$$confirm" != "y" ] && [ "$$confirm" != "Y" ]; then \
	  echo "Aborting."; exit 1; fi

	@echo "$(GREEN)Stopping and deleting all containers...$(DEFAULT)"
	@docker rm -f $$(docker ps -aq) 2>/dev/null || true

	@echo "$(GREEN)Deleting all images...$(DEFAULT)"
	@docker rmi -f $$(docker images -aq) 2>/dev/null || true

	@echo "$(GREEN)Deleting all volumes...$(DEFAULT)"
	@docker volume rm $$(docker volume ls -q) 2>/dev/null || true

	@echo "$(GREEN)Deleting all networks (except default ones)...$(DEFAULT)"
	@docker network rm $$(docker network ls -q | grep -v "bridge\|host\|none") 2>/dev/null || true

	@echo "$(GREEN)Final system cleanup...$(DEFAULT)"
	@docker system prune -a --volumes -f

	@echo "$(GREEN)Deleting mariadb and wordpress data...$(DEFAULT)"
	@sudo chown -R irozhkov:irozhkov /home/irozhkov/data/
	@rm -rf /home/irozhkov/data/mariadb/*
	@rm -rf /home/irozhkov/data/wordpress/*
	@rm -rf /home/irozhkov/data/portainer/*

	@echo "$(GREEN)All resources were deleted.$(DEFAULT)"

re: fclean all

status:
	@echo "$(GREEN)Container status:$(DEFAULT)"
	$(DC) -f $(DCF) ps

logs:
	@echo "$(GREEN)Displaying logs:$(DEFAULT)"
	$(DC) -f $(DCF) logs -f

.PHONY: all build up down clean fclean destroy re status logs
