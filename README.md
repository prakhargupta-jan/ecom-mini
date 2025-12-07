# Ecommerce API

## Prerequisites
- Docker
- [Goose](https://github.com/pressly/goose)
- [SQLC](https://docs.sqlc.dev/en/latest/)

## Running the API

```bash
docker compose up -d
```

```bash
goose up
```

```bash
go run cmd/*.go
```



## API Endpoints
- `GET /health` - Health check
- `GET /products` - Get all products
- `POST /orders` - Create a new order
