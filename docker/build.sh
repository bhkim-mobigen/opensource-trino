#!/bin/bash
# build script for trino

source ./config.sh

DIR="$( cd "$( dirname "$0" )" && pwd -P )"
cd $DIR/..

export_config # check config values

docker-compose -f docker/docker-compose.yml build