#!/bin/sh
# @copyright Copyright (c) contributors to Project Ocre,
# which has been established as Project Ocre a Series of LF Projects, LLC
#
# SPDX-License-Identifier: Apache-2.0

# Build the website from the documentation in the repository ocre-runtime.
#
# Usage: build.sh OCRE_RUNTIME OUTPUT
#
# Each version of the documentation is in a directory with its name. For now, there is only "main". Its tools have to be
# installed, see docs/contributing/RenderDocs.md there.

set -e

if [ $# -ne 2 ]; then
    echo "Usage: $0 OCRE_RUNTIME OUTPUT"
    exit 2
fi

HERE="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$(cd "$1" && pwd)"
VERSION=main

if [ -e "$2" ]; then
    echo "$2 already exists"
    exit 1
fi
mkdir -p "$2"
OUTPUT="$(cd "$2" && pwd)"

BUILD="$(mktemp -d)"
trap 'rm -rf "$BUILD"' EXIT

cmake -S "$SOURCE/docs" -B "$BUILD"
make -C "$BUILD" docs
cp -r "$BUILD/html" "$OUTPUT/$VERSION"

# To see which version of the documentation is on the website
git -C "$SOURCE" rev-parse HEAD > "$OUTPUT/$VERSION/commit.txt"

# Usage: redirect FILE ADDRESS
redirect() {
    mkdir -p "$(dirname "$1")"
    cat > "$1" <<END
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Ocre documentation</title>
<meta http-equiv="refresh" content="0; url=$2">
<link rel="canonical" href="https://docs.project-ocre.org$2">
</head>
<body><p>This page is now <a href="$2">here</a>.</p></body>
</html>
END
}

redirect "$OUTPUT/index.html" "/$VERSION/"

grep -v -e '^#' -e '^$' "$HERE/redirects.txt" | while read -r OLD NEW; do
    if [ ! -f "$OUTPUT/$VERSION/$NEW.html" ]; then
        # A page that has another name now is no reason to stop
        echo "::warning file=redirects.txt::There is no page $NEW anymore, so $OLD goes to the start page"
        NEW=index
    fi
    redirect "$OUTPUT/$OLD/index.html" "/$VERSION/$NEW.html"
done

cp "$HERE/404.html" "$OUTPUT/"
