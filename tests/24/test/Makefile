.PHONY: all clean

all:
	for i in 1 2 3 4 5; do \
		$(CC) test.c -static -O3 -Wall -DCASE=$$i -o splice-test-$$i; \
	done

clean:
	rm -f splice-test-*