FROM golang:1.27-alpine@sha256:70bd7ddea8b6cbe5d6943cde279d6b67feb10cc924fb9100d1d8757c1575b280 AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o demo-api .

FROM ghcr.io/cujarrett/base-distroless:static-debian13@sha256:a8900525705863015823b54dc37e3ae497cc7bcd4025944c1758ec46dd74f77c
COPY --from=builder /app/demo-api /demo-api
EXPOSE 8080
ENTRYPOINT ["/demo-api"]
