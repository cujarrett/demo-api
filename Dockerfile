FROM golang:1.27-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o demo-api .

FROM ghcr.io/cujarrett/base-distroless:static-debian13@sha256:30d2c3d27cd6aaa220d8716e8be5771bb3bab6222ef9f0882c3984daabf9a2ab
COPY --from=builder /app/demo-api /demo-api
EXPOSE 8080
ENTRYPOINT ["/demo-api"]
