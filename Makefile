# Makefile for ccp

PREFIX ?= $(HOME)/.local
BINDIR = $(PREFIX)/bin

.PHONY: all install uninstall clean test help

all: help

install:
	@echo "Running installation script..."
	@chmod +x install.sh
	@chmod +x ccp
	@./install.sh

uninstall:
	@echo "Uninstalling ccp..."
	@rm -f $(BINDIR)/ccp
	@echo "ccp has been uninstalled from $(BINDIR)"

clean:
	@echo "Nothing to clean (no build artifacts)"

test:
	@echo "Testing ccp..."
	@chmod +x ccp
	@./ccp mkdir test
	@echo ""
	@echo "If you see 'mkdir test' copied above, the test was successful!"

help:
	@echo "ccp - Copy command-line arguments to clipboard"
	@echo ""
	@echo "Available targets:"
	@echo "  make install   - Install ccp (interactive)"
	@echo "  make uninstall - Remove ccp"
	@echo "  make test      - Test ccp without installing"
	@echo "  make help      - Show this help message"
	@echo ""
	@echo "Usage after installation:"
	@echo "  ccp <command...>  - Copy the given arguments to clipboard"
	@echo "  ccp mkdir test    - Copies 'mkdir test' to clipboard"
