PORT ?= 8041

run: docker-up
	open http://localhost:$(PORT)

docker-up: docker-build prepare-env
	docker run --name blindfold-chess -d -p $(PORT):8041 --env-file .env blindfold-chess

docker-down:
	docker stop blindfold-chess
	docker rm blindfold-chess

docker-build:
	docker build -t blindfold-chess .

prepare-env:
	test -f .env || cp .env.example .env
