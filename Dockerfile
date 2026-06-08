FROM golang:1.22 AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 go build -o tracker .

FROM scratch

WORKDIR /app

COPY --from=builder /app/tracker .
COPY tracker.db .

CMD ["./tracker"]
