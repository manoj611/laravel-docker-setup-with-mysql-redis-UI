up:
	docker compose up -d

down:
	docker compose down

build:
	docker compose build

restart:
	docker compose restart

logs:
	docker compose logs -f

bash:
	docker compose exec app bash

composer:
	docker compose exec app composer install

migrate:
	docker compose exec app php artisan migrate

fresh:
	docker compose exec app php artisan migrate:fresh --seed

cache-clear:
	docker compose exec app php artisan optimize:clear

test:
	docker compose exec app php artisan test

mysql:
	docker compose exec mysql mysql -u root -p

	