FROM golang:1.22-alpine AS builder

WORKDIR /app

COPY . .

RUN go build -ldflags="-s -w" -o go .

FROM scratch

COPY --from=builder /app/go /go

ENTRYPOINT ["/go"]