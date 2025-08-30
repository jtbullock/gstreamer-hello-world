export PKG_CONFIG_PATH=/Library/Frameworks/GStreamer.framework/Versions/1.0/lib/pkgconfig
export PATH=/Library/Frameworks/GStreamer.framework/Versions/1.0/bin:$PATH

CC     = cc
CFLAGS = $(shell pkgconf --cflags gstreamer-1.0`)
LIBS   = $(shell pkgconf --libs gstreamer-1.0`)

all: gstreamer-hello-world

gstreamer-hello-world: gstreamer-hello-world.c
	$(CC) $(CFLAGS) gstreamer-hello-world.c -o bin/gstreamer-hello-world $(LIBS)

clean:
	rm -f bin/gstreamer-hello-world

run: gstreamer-hello-world
	./bin/gstreamer-hello-world
