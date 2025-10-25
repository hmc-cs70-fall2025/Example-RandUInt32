CXX      = clang++
CXXFLAGS = -g -std=c++20 -Wall -Wextra -pedantic
LIBS     = -lranduint32
TARGETS  = myrand

all: $(TARGETS)

myrand: myrand.o
	$(CXX) -o $@ $^ $(LIBS)

myrand.o: myrand.cpp
	$(CXX) $(CXXFLAGS) -c $<

clean:
	rm -f *.o $(TARGETS)
