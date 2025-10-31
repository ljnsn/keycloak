#!/bin/bash

docker build -t sso-theme:latest .
docker run --rm -it --volume ${PWD}/theme:/build/theme sso-theme:latest
docker image rm sso-theme:latest
