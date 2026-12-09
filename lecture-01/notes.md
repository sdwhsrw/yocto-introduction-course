## Makefile

```makefile
CROSS_COMPILE = aarch64-linux-cc
CFLAGS = -Wall -Wextra
# -Wall enables many useful warnings. 
# -Wextra enables additional warnings.
OUT = hello

# 1. Compile the library source into an object suitable for a shared library.
# object: .o file 
# .o file is a compiled binary object file, but it’s not usually a complete, runnable program. It contains machine code plus information the linker needs, such as unresolved references to other functions.

all: app

message.o: message.c message.h
	$(CROSS_COMPILE) -Wall -Wextra -fPIC -c message.c -o message.o

# 2. Link that object as a shared library.
# -shared tells the linker to create a shared library (.so) instead of an executable.

libmessage.so: message.o
	$(CROSS_COMPILE) -Wall -Wextra -shared -o libmessage.so message.o

# 3. Compile the application and link it against libmessage.so using the library's name, not by adding the library source to the executable.
# -lmessage means “link with libmessage.so” (-l adds the lib prefix and finds the library file).
# 4.Recompile an object when its source or relevant header changes.

app: main.c message.h libmessage.so
	$(CROSS_COMPILE) -Wall -Wextra main.c -L. -lmessage -o $(OUT)
# 	$(CROSS_COMPILE) -Wall -Wextra main.c ./libmessage.so -L. -o app


#5. make clean must remove the executable, library, and object files.

clean:
	rm -f $(OUT) libmessage.so message.o

verify: libmessage.so $(OUT)
	file libmessage.so
	file $(OUT)

inspect: libmessage.so $(OUT)
	aarch64-linux-readelf -d hello | grep NEEDED
	aarch64-linux-readelf -l hello
	aarch64-linux-readelf -s hello | grep -E "main|printf|puts"

	aarch64-linux-readelf -d libmessage.so | grep NEEDED
	aarch64-linux-readelf -l libmessage.so
	aarch64-linux-readelf -s libmessage.so | grep -E "main|printf|puts"


.PHONY: clean all
```

## Questions and command output

```text
# ❓ Which compiler option produces position-independent code, and why is it used for shared-library objects?
# -fPIC
# “Position” means the library’s address in memory, not its position on disk.

# ❓ Why does successfully compiling on your Linux PC not imply that the resulting program can run on that PC?
# to run it , 1) the pc must running linux 2) under arm64 linux 3) same c standatrd library 4) 

# Which NEEDED entry in hello records its dependency on your library?
#  0x0000000000000001 (NEEDED)             Shared library: [libmessage.so]


# 	6: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND puts@GLIBC_2.17 (2)
# 	65: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND puts@GLIBC_2.17
```
