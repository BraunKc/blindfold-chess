FROM golang:1.27-alpine AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o ./server ./cmd/main.go

FROM alpine:3.24

WORKDIR /app

COPY --from=builder /app/server /app/server

COPY --from=builder /app/migrations /app/migrations
COPY --from=builder /app/config /app/config
COPY --from=builder /app/web /app/web

EXPOSE 8041

CMD ["/app/server"]
