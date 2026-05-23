FROM golang:1.24.2-bookworm AS build

WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags="-s -w" -o /out/outline_http_proxy .

FROM gcr.io/distroless/base-debian12:nonroot

WORKDIR /

COPY --from=build /out/outline_http_proxy /outline_http_proxy

EXPOSE 3128

ENTRYPOINT ["/outline_http_proxy"]