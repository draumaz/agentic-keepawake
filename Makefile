PREFIX     ?= /usr
BINDIR     ?= $(PREFIX)/bin
UNITDIR    ?= $(PREFIX)/lib/systemd/system
DOCDIR     ?= $(PREFIX)/share/doc/agentic-keepawake
DESTDIR    ?=

.PHONY: all check install uninstall

all:

check:
	bash -n bin/agentic-keepawake

install:
	install -Dm755 bin/agentic-keepawake $(DESTDIR)$(BINDIR)/agentic-keepawake
	install -Dm644 etc/systemd/system/agentic-keepawake.service \
		$(DESTDIR)$(UNITDIR)/agentic-keepawake.service
	install -Dm644 README.md $(DESTDIR)$(DOCDIR)/README.md

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/agentic-keepawake
	rm -f $(DESTDIR)$(UNITDIR)/agentic-keepawake.service
	rm -rf $(DESTDIR)$(DOCDIR)
