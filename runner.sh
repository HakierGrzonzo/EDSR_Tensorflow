#!/bin/bash

set -e

docker build . --tag edsr 

docker run -it --rm --volume $(pwd):/app --user 1000 edsr python main.py $@
