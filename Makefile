PREFIX ?= /usr
DESTDIR ?=

.PHONY: install test check

install:
	install -Dm755 rf-stack-update "$(DESTDIR)$(PREFIX)/bin/rf-stack-update"
	install -Dm644 systemd/rf-stack-update.service "$(DESTDIR)$(PREFIX)/lib/systemd/user/rf-stack-update.service"
	install -Dm644 systemd/rf-stack-update.timer "$(DESTDIR)$(PREFIX)/lib/systemd/user/rf-stack-update.timer"

test:
	bash ./rf-stack-update --help >/dev/null
	bash tests/test-rf-stack-update-subq.sh

check:
	bash -n rf-stack-update tests/test-rf-stack-update-subq.sh
	@if command -v shellcheck >/dev/null 2>&1; then \
	  shellcheck -x -e SC1090,SC1091,SC2016 rf-stack-update tests/test-rf-stack-update-subq.sh; \
	fi
