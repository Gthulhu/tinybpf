.PHONY: help build test bench cover vet fmt lint check clean doctor setup vm sync e2e example

.DEFAULT_GOAL := build

BIN := tinybpf
VERSION ?= $(shell git describe --tags --always --dirty 2>/dev/null || echo dev)
LDFLAGS := -s -w -X github.com/kyleseneker/tinybpf/internal/cli.Version=$(VERSION)

help:
	@echo "tinybpf Makefile targets:"
	@echo "  build              Build the tinybpf binary"
	@echo "  test               Run unit tests"
	@echo "  bench              Run transform-pass benchmarks"
	@echo "  cover              Run tests with coverage report"
	@echo "  vet                Run go vet"
	@echo "  lint               Run golangci-lint"
	@echo "  check              lint + test"
	@echo "  fmt                Format with gofmt"
	@echo "  doctor             Build and run toolchain diagnostic"
	@echo "  setup              Install dev dependencies"
	@echo "  vm                 Create and boot a QEMU VM (macOS only)"
	@echo "  sync               Sync repo into the VM"
	@echo "  e2e                Run E2E validation (Linux, requires root)"
	@echo "  example NAME=<n>   Build CLI + a specific example"
	@echo "  clean              Remove build artifacts"

build:
	CGO_ENABLED=0 go build -ldflags "$(LDFLAGS)" -trimpath -o $(BIN) ./cmd/tinybpf

test:
	go test ./...

bench:
	go test -bench=. -benchmem ./internal/transform/

cover:
	go test -coverprofile=coverage.out ./...
	go tool cover -func=coverage.out

vet:
	go vet ./...

fmt:
	gofmt -w .

lint:
	golangci-lint run ./...

check: lint test

clean:
	rm -f $(BIN) coverage.out
	rm -rf build/ dist/

doctor: build
	./$(BIN) doctor

example:
ifndef NAME
	$(error NAME is required. Usage: make example NAME=tracepoint-connect)
endif
	@echo "[1/3] build tinybpf"
	@CGO_ENABLED=0 go build -ldflags "$(LDFLAGS)" -trimpath -o $(BIN) ./cmd/tinybpf
	@echo "[2/3] tinybpf build -> examples/$(NAME)/build/"
	@cd examples/$(NAME) && ../../$(BIN) build --verbose ./bpf
	@echo "[3/3] go build loader -> examples/$(NAME)/build/"
	@cd examples/$(NAME) && go build -o build/ ./cmd/...

setup:
	@./scripts/setup.sh

vm:
	@./scripts/create-vm.sh

sync:
	tar czf /tmp/tinybpf.tar.gz --exclude=.git --exclude=build --exclude=dist .
	scp -P 2222 /tmp/tinybpf.tar.gz ubuntu@localhost:/tmp/
	ssh -p 2222 ubuntu@localhost 'export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"; mkdir -p ~/tinybpf && cd ~/tinybpf && tar xzf /tmp/tinybpf.tar.gz'

e2e:
	sudo ./scripts/e2e.sh
