#!/usr/bin/env sh
MAVEN_VERSION=3.9.9
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
WRAPPER_DIR="$BASE_DIR/.mvn/wrapper"
MAVEN_HOME="$WRAPPER_DIR/apache-maven-$MAVEN_VERSION"
MAVEN_BIN="$MAVEN_HOME/bin/mvn"
if [ ! -x "$MAVEN_BIN" ]; then
  echo "Maven was not found locally. Downloading Maven $MAVEN_VERSION..."
  mkdir -p "$WRAPPER_DIR"
  if command -v curl >/dev/null 2>&1; then
    curl -L "https://archive.apache.org/dist/maven/maven-3/$MAVEN_VERSION/binaries/apache-maven-$MAVEN_VERSION-bin.zip" -o "$WRAPPER_DIR/apache-maven.zip"
  else
    wget "https://archive.apache.org/dist/maven/maven-3/$MAVEN_VERSION/binaries/apache-maven-$MAVEN_VERSION-bin.zip" -O "$WRAPPER_DIR/apache-maven.zip"
  fi
  unzip -o "$WRAPPER_DIR/apache-maven.zip" -d "$WRAPPER_DIR"
fi
exec "$MAVEN_BIN" "$@"
