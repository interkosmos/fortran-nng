.POSIX:

PREFIX = /opt

CC   = gcc
FC   = gfortran
AR   = ar
RM   = /bin/rm
FORD = ford

DEBUG   = -g -O0 -Wall -std=f2018
RELEASE = -O2

CFLAGS  = $(RELEASE) -I$(PREFIX)/include
FFLAGS  = $(RELEASE)
ARFLAGS = rcs
LDFLAGS = -L$(PREFIX)/lib
LDLIBS  = -Wl,-rpath=$(PREFIX)/lib -L$(PREFIX)/lib -lnng
INCDIR  = $(PREFIX)/include/libfortran-nng
LIBDIR  = $(PREFIX)/lib
TARGET  = libfortran-nng.a

SRC = src/nng.F90 \
      src/nng_http.f90 \
      src/nng_macro.c \
      src/nng_util.f90
OBJ = nng.o \
      nng_http.o \
      nng_macro.o \
      nng_util.o

.PHONY: all clean doc examples install

# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# Library
# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -c src/nng_macro.c
	$(FC) $(FFLAGS) -c src/nng_util.f90
	$(FC) $(FFLAGS) -c src/nng.F90
	$(FC) $(FFLAGS) -c src/nng_http.f90
	$(AR) $(ARFLAGS) $(TARGET) $(OBJ)

# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# Examples
# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
examples: async bus http_client pair pipeline pubsub pubsub_forwarder reqrep survey

async: $(TARGET) examples/async.f90
	$(FC) $(FFLAGS) $(LDFLAGS) -o async examples/async.f90 $(TARGET) $(LDLIBS)

bus: $(TARGET) examples/bus.f90
	$(FC) $(FFLAGS) $(LDFLAGS) -o bus examples/bus.f90 $(TARGET) $(LDLIBS)

http_client: $(TARGET) examples/http_client.f90
	$(FC) $(FFLAGS) $(LDFLAGS) -o http_client examples/http_client.f90 $(TARGET) $(LDLIBS)

pair: $(TARGET) examples/pair.f90
	$(FC) $(FFLAGS) $(LDFLAGS) -o pair examples/pair.f90 $(TARGET) $(LDLIBS)

pipeline: $(TARGET) examples/pipeline.f90
	$(FC) $(FFLAGS) $(LDFLAGS) -o pipeline examples/pipeline.f90 $(TARGET) $(LDLIBS)

pubsub: $(TARGET) examples/pubsub.f90
	$(FC) $(FFLAGS) $(LDFLAGS) -o pubsub examples/pubsub.f90 $(TARGET) $(LDLIBS)

pubsub_forwarder: $(TARGET) examples/pubsub_forwarder.f90
	$(FC) $(FFLAGS) $(LDFLAGS) -o pubsub_forwarder examples/pubsub_forwarder.f90 $(TARGET) $(LDLIBS)

reqrep: $(TARGET) examples/reqrep.f90
	$(FC) $(FFLAGS) $(LDFLAGS) -o reqrep examples/reqrep.f90 $(TARGET) $(LDLIBS)

survey: $(TARGET) examples/survey.f90
	$(FC) $(FFLAGS) $(LDFLAGS) -o survey examples/survey.f90 $(TARGET) $(LDLIBS)

# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# Documentation
# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
doc:
	$(FORD) ford.md

# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# Installation
# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
install: $(TARGET)
	@echo "--- Installing $(TARGET) to $(LIBDIR)/ ..."
	install -d $(LIBDIR)
	install -m 644 $(TARGET) $(LIBDIR)/
	@echo "--- Installing module files to $(INCDIR)/ ..."
	install -d $(INCDIR)
	install -m 644 nng.mod $(INCDIR)/
	install -m 644 nng_http.mod $(INCDIR)/
	install -m 644 nng_util.mod $(INCDIR)/

# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# Cleaning
# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
clean:
	$(RM) -rf *.mod
	$(RM) -rf *.o
	$(RM) -rf $(TARGET)
	$(RM) -rf async
	$(RM) -rf bus
	$(RM) -rf http_client
	$(RM) -rf pair
	$(RM) -rf pipeline
	$(RM) -rf pubsub
	$(RM) -rf pubsub_forwarder
	$(RM) -rf reqrep
	$(RM) -rf survey
