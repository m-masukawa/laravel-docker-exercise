.PHONY: up down restart migrate tinker logs ps bash
up:
	docker-compose up -d
down:
	docker-compose down
restart:
	docker-compose down && docker-compose up -d
migrate:
	docker-compose exec app php artisan migrate
tinker:
	docker-compose exec app php artisan tinker
logs:
	docker-compose logs -f
ps:
	docker-compose ps
bash:
	docker-compose exec app bash