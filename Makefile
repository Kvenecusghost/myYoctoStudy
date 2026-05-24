CC ?= gcc
CFLAGS ?= -Wall -O2
LDFLAGS ?=
V ?= 1

TARGET = myYoctoStudy

ifeq ($(V),1)
    FUNC_SOURCE = func1.c
else ifeq ($(V),2)
    FUNC_SOURCE = func2.c
else
    $(error V must be 1 or 2)
endif

SOURCES = main.c $(FUNC_SOURCE)
OBJECTS = $(SOURCES:.c=.o)

.PHONY: all clean install uninstall

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJECTS) $(TARGET)

install: $(TARGET)
	install -d $(DESTDIR)
	install -m 0755 $(TARGET) $(DESTDIR)

uninstall:
	rm $(DESTDIR)/$(TARGET)
