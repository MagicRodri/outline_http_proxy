# outline_http_proxy

An HTTP proxy for Outline transports.

## Run locally

Build the binary:

```bash
go build ./...
```

Run it directly:

```bash
./outline_http_proxy -transport 'YOUR_TRANSPORT_CONFIG'
```

The proxy listens on `0.0.0.0:3128` by default and serves the URL proxy path at `/proxy`.

## Run with Docker

Build the image:

```bash
docker build -t outline_http_proxy:local .
```

Run the container:

```bash
docker run --rm -p 3128:3128 outline_http_proxy:local -transport 'YOUR_TRANSPORT_CONFIG'
```

Run it in the background:

```bash
docker run -d --name outline-http-proxy -p 3128:3128 outline_http_proxy:local -transport 'YOUR_TRANSPORT_CONFIG'
```

## Flags

- `-transport`: transport config passed to the Outline SDK.
- `-listen`: bind address for the proxy. Default is `0.0.0.0:3128`.
- `-urlProxyPrefix`: path prefix for the URL proxy. Set to an empty string to disable it.