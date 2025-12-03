FROM ubuntu:24.04
RUN set -e; \
    export DEBIAN_FRONTEND=noninteractive; \
    apt-get update; \
    apt-get install -y libfontconfig1-dev ninja-build clang libclang-dev libc6-dev cmake curl; \
    rm -rf /var/lib/apt/lists/*;
ENV RUSTUP_AUTO_INSTALL=0
ENV RUSTUP_TOOLCHAIN=1.91.1
ENV RUSTUP_HOME=/usr/local/rustup
ENV CARGO_HOME=/usr/local/cargo
ENV PATH=/usr/local/cargo/bin:$PATH
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path
RUN rustup install $RUSTUP_TOOLCHAIN
WORKDIR /build
COPY . .
RUN cargo build --bin coremark --profile bench
CMD cargo run --bin coremark --profile bench
