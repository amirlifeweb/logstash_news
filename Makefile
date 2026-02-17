#!make

all: update restart logs

init:
	@echo "===== Initialize ====="
	cp -n pipeline/fix/default.conf.sample pipeline/fix/test.conf
	cp -n variables.env.example variables.env
	cp -n .env.example .env
	nano .env

build: .env
	@echo "===== Docker build ====="
	docker-compose build --compress --parallel

up: .env
	@echo "===== Docker up ====="
	docker-compose up -d

down: .env
	@echo "===== Docker down ====="
	docker-compose down --remove-orphans

stop: .env
	@echo "===== Docker stop ====="
	docker-compose stop

restart: .env
	@echo "===== Docker restart ====="
	make down
	make start

remove: stop
	@echo "===== Remove containers ====="
	docker-compose rm -f

logs: .env
	@echo "===== Docker logs ====="
	docker-compose logs -f

run: .env
	@echo "===== Docker run container ====="
	docker-compose run --rm logstash bash

exec: .env
	@echo "===== Docker exec container ====="
	docker-compose exec logstash bash

stats:
	@echo "===== Docker stats ====="
	docker stats

ps:
	@echo "===== Print state of containers ====="
	docker-compose ps

update:
	@echo "===== Git Update ====="
	git pull
