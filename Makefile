.PHONY: build up down clean logs ps

build:
docker compose build

up:
docker compose up -d --build

down:
docker compose down

clean:
docker compose down -v

logs:
docker compose logs -f

ps:
docker compose ps
