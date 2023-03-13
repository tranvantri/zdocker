#!/usr/bin/env bash
VERSION=dev-v1.2.2

docker build . -t foxsystem/metafox-fpm:$VERSION && docker push foxsystem/metafox-fpm:$VERSION

echo "done"
