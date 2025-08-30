export PKG_CONFIG_PATH=/Library/Frameworks/GStreamer.framework/Versions/1.0/lib/pkgconfig
export PATH:=/Library/Frameworks/GStreamer.framework/Versions/1.0/bin:$(PATH)
export TEST_VAR=/Users/joshbullock

CC     = cc
CFLAGS = $(shell pkgconf --define-variable=PATH=$(PATH) --define-variable=PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) --cflags gstreamer-1.0`)
LIBS   = $(shell pkgconf --define-variable=PATH=$(PATH) --define-variable=PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) --libs gstreamer-1.0`)

all: gstreamer-hello-world

gstreamer-hello-world: gstreamer-hello-world.c
	$(CC) $(CFLAGS) gstreamer-hello-world.c -o bin/gstreamer-hello-world $(LIBS)

clean:
	rm -f bin/gstreamer-hello-world

	#@echo "CFLAGS: $(CFLAGS)" 
	#@echo "LIBS: $(LIBS)"
	#@echo "test: $(TEST_VAR)"
test:
	@echo "PKG_CONFIG_PATH: $(PKG_CONFIG_PATH)"
	@echo "PATH: $(PATH)"

	@echo $(shell pkgconf --cflags gstreamer-1.0)

run: gstreamer-hello-world
	./bin/gstreamer-hello-world
