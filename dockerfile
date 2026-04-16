FROM golang:latest

WORKDIR /app

COPY . .

RUN go build -o main .
RUN go install -tags 'postgres' github.com/golang-migrate/migrate/v4/cmd/migrate@latest

EXPOSE 8080

CMD ["./main"]