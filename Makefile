CXX      ?= g++
CXXFLAGS ?= -std=c++17 -Wall -Iinclude
SRC      := $(wildcard src/*.cpp)
HEADERS  := $(wildcard include/*.h)
TARGET   := academic_system

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(SRC) $(HEADERS)
	$(CXX) $(CXXFLAGS) $(SRC) -o $(TARGET)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET) $(TARGET).exe
