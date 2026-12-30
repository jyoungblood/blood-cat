BLOOD := $(shell command -v blood || echo "$(HOME)/.blood/bin/blood")
INSTALL_DIR ?= $(HOME)/Applications
APP := Blood Cat.app
CONTENTS := $(APP)/Contents

.PHONY: app check run install
app:
	mkdir -p "$(CONTENTS)/MacOS" "$(CONTENTS)/Resources"
	"$(BLOOD)" build --release -o "$(CONTENTS)/MacOS/BloodCat"
	cp Info.plist "$(CONTENTS)/"
	cp LICENSE COPYING Cat.icns "$(CONTENTS)/Resources/"
	plutil -lint "$(CONTENTS)/Info.plist"
	codesign --force --sign - "$(APP)"
	codesign --verify --strict "$(APP)"

check:
	"$(BLOOD)" check
	"$(BLOOD)" test
	"$(BLOOD)" lint

run: app
	open "$(APP)"

install: app
	mkdir -p "$(INSTALL_DIR)"
	ditto "$(APP)" "$(INSTALL_DIR)/$(APP)"
	codesign --verify --strict "$(INSTALL_DIR)/$(APP)"
