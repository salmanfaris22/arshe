.PHONY: dev server client install install-server install-client seed

dev:
	@npx concurrently --names "SERVER,CLIENT" --prefix-colors "cyan,magenta" \
		"cd server && npm run dev" \
		"cd client && npm run dev"

server:
	cd server && npm run dev

client:
	cd client && npm run dev

install:
	npm install
	cd server && npm install
	cd client && npm install

install-server:
	cd server && npm install

install-client:
	cd client && npm install

seed:
	cd server && node seed.js
