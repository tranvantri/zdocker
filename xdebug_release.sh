#!/usr/bin/env bash
VERSION=7.4-xdebug

docker build -f Dockerfile.xdebug . -t foxsystem/phpfoxv5:$VERSION && docker push foxsystem/phpfoxv5:$VERSION

echo "done"
