# Build static binary
build:
    CGO_ENABLED=0 go build -ldflags="-s -w" -o dwell

# Build and install to PATH
install:
    CGO_ENABLED=0 go build -ldflags="-s -w" -o dwell
    mv dwell /usr/local/bin/dwell

# Clean build artifacts
clean:
    rm -f dwell

# Run without building (useful for testing)
run *args:
    go run . {{args}}
