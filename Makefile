TARGET = build/reigo
BOOTSTRAP = bootstrap/reigo.fs
SOURCES = src/*.rg

all: $(TARGET)

$(TARGET): $(SOURCES) $(BOOTSTRAP)
	mkdir -p build
	gforth $(BOOTSTRAP)

clean:
	rm -rf build/

.PHONY: all clean