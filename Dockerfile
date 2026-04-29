FROM golang:1.21-alpine AS build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
ARG TARGETOS TARGETARCH
RUN CGO_ENABLED=0 GOOS=${TARGETOS} GOARCH=${TARGETARCH} \
    go build -trimpath -ldflags="-s -w" -o /out/cosmos-exporter

FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=build /out/cosmos-exporter /cosmos-exporter
ENTRYPOINT ["/cosmos-exporter"]
