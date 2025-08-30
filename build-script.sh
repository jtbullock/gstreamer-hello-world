#!/bin/sh

# Tell pkg-config where to find the .pc files
export PKG_CONFIG_PATH=/Library/Frameworks/GStreamer.framework/Versions/1.0/lib/pkgconfig

# We will use the pkg-config provided by the GStreamer.framework
export PATH=/Library/Frameworks/GStreamer.framework/Versions/1.0/bin:$PATH

# Compile
cc -c basic-tutorial.c -o bin/basic-tutorial.o `pkgconf --cflags gstreamer-1.0`

# Link
cc -o bin/basic-tutorial bin/basic-tutorial.o `pkgconf --libs gstreamer-1.0`
