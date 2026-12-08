# ---- Stage 1: compile a static Go binary ----
FROM golang:1.24-alpine AS builder
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags="-s -w" -o /out/dashboard .

# ---- Stage 2: minimal runtime image ----
FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=builder /out/dashboard /dashboard
USER nonroot:nonroot
EXPOSE 8081
ENTRYPOINT ["/dashboard"]
