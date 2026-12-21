#!/bin/sh
# Compile src/ and test/ for Java 17, then run every *Test class with assertions on.
set -eu
cd "$(dirname "$0")"
rm -rf out/cli
mkdir -p out/cli
find src test -name '*.java' > out/sources.txt
javac --release 17 -Xlint:all -d out/cli @out/sources.txt
found=0
for f in $(find test -name '*Test.java' | sort); do
    class=$(echo "$f" | sed 's|^test/||; s|\.java$||; s|/|.|g')
    echo "== $class"
    java -ea -cp out/cli "$class"
    found=$((found + 1))
done
echo "$found test class(es) passed"
