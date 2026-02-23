APP_NAME = SpaceLabel
BUILD_DIR = build
APP_BUNDLE = $(BUILD_DIR)/$(APP_NAME).app
CONTENTS_DIR = $(APP_BUNDLE)/Contents
MACOS_DIR = $(CONTENTS_DIR)/MacOS
RESOURCES_DIR = $(CONTENTS_DIR)/Resources

SOURCES = $(wildcard Sources/*.swift)
SWIFT_FLAGS = -O -whole-module-optimization

.PHONY: build run install clean

build: $(APP_BUNDLE)

$(APP_BUNDLE): $(SOURCES) Resources/Info.plist
	@mkdir -p $(MACOS_DIR) $(RESOURCES_DIR)
	swiftc $(SWIFT_FLAGS) \
		-o $(MACOS_DIR)/$(APP_NAME) \
		-framework Cocoa \
		-framework SwiftUI \
		-framework CoreGraphics \
		$(SOURCES)
	cp Resources/Info.plist $(CONTENTS_DIR)/Info.plist
	@echo "Build complete: $(APP_BUNDLE)"

run: build
	@open $(APP_BUNDLE)

install: build
	@cp -R $(APP_BUNDLE) /Applications/
	@echo "Installed to /Applications/$(APP_NAME).app"

clean:
	@rm -rf $(BUILD_DIR)
	@echo "Clean complete"
