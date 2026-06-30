# stage 1: build dependencies
FROM rust:1.78-alpine3.18 AS builder
WORKDIR /sources

# install build dependencies
RUN apk add --no-cache build-base musl-dev

# copy only the manifests first to cache dependency resolution
COPY Cargo.toml ./
COPY Cargo.lock ./

# create a dummy main.rs to build dependencies only
RUN mkdir src && \
    echo "fn main() {}" > src/main.rs && \
    cargo build --release

# copy the actual source code and tests
COPY src ./src
COPY tests ./tests

# 1) touch main.rs to force a rebuild of the application code (but not dependencies)
# 2) run tests
# 3) if test succeed, build project
RUN touch src/main.rs && \
    cargo test --release && \
    cargo build --release


# stage 2: minimal runtime image
FROM alpine:3.17
WORKDIR /sources
COPY --from=builder /sources/target/release/rust-code /usr/local/bin/rust-code

ENTRYPOINT ["rust-code"]
