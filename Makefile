CXX = clang++
CXXFLAGS = -std=c++17 -Wall -Wextra -O2

all: Lab_10_1_B UnitTest_10_1_B

Lab_10_1_B: Lab_10_1_B.cpp io.cpp calc.cpp student.h io.h calc.h
	$(CXX) $(CXXFLAGS) Lab_10_1_B.cpp io.cpp calc.cpp -o $@

UnitTest_10_1_B: UnitTest_10_1_B.cpp calc.cpp student.h calc.h doctest.h
	$(CXX) $(CXXFLAGS) UnitTest_10_1_B.cpp calc.cpp -o $@

check: UnitTest_10_1_B
	./UnitTest_10_1_B

clean:
	rm -rf Lab_10_1_B UnitTest_10_1_B *.dSYM
