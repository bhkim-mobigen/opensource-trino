#!/bin/bash
# build script for trino

source ./config.sh

DIR="$( cd "$( dirname "$0" )" && pwd -P )"
cd $DIR/..

export_config # check config values

export DATA_CATALOG_SOLUTION_DATA=/DATA_CATALOG/data
export IMG_VERSION=0.6

docker-compose -f docker/docker-compose.yml build