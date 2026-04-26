.PHONY: install uninstall test lint format

BINDIR ?= /usr/local/bin
NAME = simple-script
SRC = bin/simple-script.sh
INST = $(BINDIR)/$(NAME)

install:
	cp $(SRC) $(INST)
	chmod +x $(INST)
	@echo "Installed to $(INST)"

uninstall:
	rm -f $(INST)
	@echo "Removed $(INST)"

test:
	@bash $(SRC) --version

lint:
	@if command -v shellcheck >/dev/null 2>&1; then \
		shellcheck $(SRC); \
	else \
		echo "shellcheck not found, skipping"; \
	fi

format:
	@if command -v shfmt >/dev/null 2>&1; then \
		shfmt -w $(SRC); \
	else \
		echo "shfmt not found, skipping"; \
	fi
