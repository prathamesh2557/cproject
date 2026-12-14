CC ?= cc
CFLAGS += -Wall -Wextra -O2 $(shell pkg-config --cflags gtk+-3.0 sqlite3)
LDLIBS += $(shell pkg-config --libs gtk+-3.0 sqlite3)
all: caredesk
caredesk: main.c
	$(CC) $(CFLAGS) main.c -o $@ $(LDLIBS)
clean:
	rm -f caredesk caredesk.exe
.PHONY: all clean
