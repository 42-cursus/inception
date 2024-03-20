# --------- GLOBAL VARIABLES ----------
SHELL := bash
.SHELLFLAGS := -eu -o pipefail -c # strict bash mode
MAKEFLAGS += --warn-undefined-variables # warn about Make variables that don’t exist
MAKEFLAGS += --no-print-directory # don’t print the directory name before executing a recipe
.DELETE_ON_ERROR:


# ------------ FORMATTING -------------
# see https://misc.flogisoft.com/bash/tip_colors_and_formatting
FG_BLACK 			:= \033[30m
FG_RED 				:= \033[31m
FG_GREEN 			:= \033[32m
FG_YELLOW 			:= \033[33m
FG_BLUE 			:= \033[34m
FG_MAGENTA 			:= \033[35m
FG_CYAN 			:= \033[36m
FG_LIGHT_GRAY 		:= \033[37m
FG_DEFAULT 			:= \033[39m
FG_DARK_GRAY 		:= \033[90m
FG_LIGHT_RED 		:= \033[91m
FG_LIGHT_GREEN 		:= \033[92m
FG_LIGHT_YELLOW 	:= \033[93m
FG_LIGHT_BLUE 		:= \033[94m
FG_LIGHT_MAGENTA 	:= \033[95m
FG_LIGHT_CYAN 		:= \033[96m
FG_WHITE 			:= \033[97m
FG_ORANGE			:= \e[38;5;208m

BG_BLACK 			:= \033[40m
BG_RED 				:= \033[41m
BG_GREEN 			:= \033[42m
BG_YELLOW 			:= \033[43m
BG_BLUE 			:= \033[44m
BG_MAGENTA 			:= \033[45m
BG_CYAN 			:= \033[46m
BG_LIGHT_GRAY 		:= \033[47m
BG_DEFAULT 			:= \033[49m
BG_DARK_GRAY 		:= \033[100m
BG_LIGHT_RED 		:= \033[101m
BG_LIGHT_GREEN 		:= \033[102m
BG_LIGHT_YELLOW 	:= \033[103m
BG_LIGHT_BLUE 		:= \033[104m
BG_LIGHT_MAGENTA 	:= \033[105m
BG_LIGHT_CYAN 		:= \033[106m
BG_WHITE 			:= \033[107m

BOLD		:= \033[1m
DIM			:= \033[2m
ITALIC		:= \033[3m
UNDERLINE	:= \033[4m
STRIKED		:= \033[9m
RESET		:= \033[0m


# ---------- BASIC VARIABLES ----------
DOCKER_COMPOSE := docker-compose -f srcs/docker-compose.yml

RM := rm -rf
USER := $(shell whoami)


# --------- PROJECT VARIABLES ---------
DATA_DIR := ~/data


# -------------- RECIPES --------------
up:
	@echo -e "\n$(BOLD)Hello $(FG_ORANGE)$(USER)$(RESET)"
	@echo -e "\nCreating $(FG_LIGHT_BLUE)$(ITALIC)data directory$(RESET)..."
	mkdir -p $(DATA_DIR)/{mariadb,wordpress} -m 777
	@echo -e "\nStarting $(FG_LIGHT_BLUE)$(ITALIC)Docker containers$(RESET)..."
	$(DOCKER_COMPOSE) up -d --build --remove-orphans

down:
	@echo -e "\n$(FG_YELLOW)[DOWN]$(RESET) Stopping $(FG_LIGHT_BLUE)$(ITALIC)Docker containers$(RESET)..."
	$(DOCKER_COMPOSE) down

clean:
	@echo -e "\n$(FG_RED)[CLEAN]$(RESET) Removing $(FG_LIGHT_BLUE)$(ITALIC)Docker containers and dependencies$(RESET)..."
	$(DOCKER_COMPOSE) down --rmi all --volumes
	@echo -e "\n$(FG_RED)[CLEAN]$(RESET) Removing $(FG_LIGHT_BLUE)$(ITALIC)data directory$(RESET)..."
	sudo $(RM) $(DATA_DIR)

purge: clean
	@echo -e "\n$(FG_RED)$(BOLD)[FCLEAN]$(RESET) Removing $(FG_LIGHT_BLUE)$(ITALIC)Docker volumes$(RESET)..."
	docker volume prune --force
	@echo -e "\n$(FG_RED)$(BOLD)[FCLEAN]$(RESET) Removing $(FG_LIGHT_BLUE)$(ITALIC)Docker networks$(RESET)..."
	docker network prune --force
	@echo -e "\n$(FG_RED)$(BOLD)[FCLEAN]$(RESET) Removing $(FG_LIGHT_BLUE)$(ITALIC)Docker images$(RESET)..."
	docker image prune --force --all
	@echo -e "\n$(FG_RED)$(BOLD)[PURGE]$(RESET) Removing $(FG_LIGHT_BLUE)$(ITALIC)Docker system$(RESET)..."
	docker system prune --force --all --volumes

show:
	@echo -e "\n$(FG_LIGHT_BLUE)$(ITALIC)Docker containers$(RESET):"
	$(DOCKER_COMPOSE) ps
	@echo -e "\n$(FG_LIGHT_BLUE)$(ITALIC)Docker networks$(RESET):"
	docker network ls
	@echo -e "\n$(FG_LIGHT_BLUE)$(ITALIC)Docker volumes$(RESET):"
	docker volume ls
	@echo -e "\n$(FG_LIGHT_BLUE)$(ITALIC)Docker images$(RESET):"
	docker images
	@echo -e "\n$(FG_LIGHT_BLUE)$(ITALIC)Docker logs$(RESET):"
	$(DOCKER_COMPOSE) logs --tail 10

logs: up
	$(DOCKER_COMPOSE) logs -f

re: down
	@$(MAKE) up

relogs: re
	$(DOCKER_COMPOSE) logs -f

.PHONY: up down clean fclean show re
