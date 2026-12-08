# ---- Stage 1: compile a static Go binary ----
FROM golang:1.24-alpine AS builder
WORKDIR /src
# Copy module files first so dependency downloads are cached
COPY go.mod go.sum ./
RUN go mod download
COPY . .
# CGO_ENABLED=0 -> fully static binary (no libc needed), so it runs on a minimal base
RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags="-s -w" -o /out/worker .

# ---- Stage 2: minimal runtime image ----
# distroless/static: no shell, no package manager, just CA certs and a nonroot user
FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=builder /out/worker /worker
USER nonroot:nonroot
EXPOSE 8090
ENTRYPOINT ["/worker"]
