.PHONY: install test lint clean release

PREFIX ?= /usr/local
BINDIR = $(PREFIX)/bin
SKILLDIR = ~/.openclaw/skills/openclaw-secret-manager

install:
	install -d $(BINDIR)
	install -m 755 openclaw-secret-manager $(BINDIR)/
	@echo "Installed to $(BINDIR)/openclaw-secret-manager"

install-skill:
	mkdir -p $(SKILLDIR)
	cp -r * $(SKILLDIR)/
	@echo "Installed skill to $(SKILLDIR)"

test:
	bash -n openclaw-secret-manager
	@echo "Syntax OK"

lint:
	shellcheck -s bash openclaw-secret-manager

clean:
	rm -rf test-config/

release:
	@echo "Creating release v$(VERSION)..."
	git tag -a v$(VERSION) -m "Release v$(VERSION)"
	git push origin v$(VERSION)
