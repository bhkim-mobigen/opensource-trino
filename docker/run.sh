#!/bin/bash
# 현재 파일 경로의 상위 폴더를 기준으로 실행

source ./config.sh

DIR="$( cd "$( dirname "$0" )" && pwd -P )"
cd $DIR/..

export_config # check config values

export DATA_CATALOG_SOLUTION_DATA=/DATA_CATALOG/data
export IMG_VERSION=0.6

if [ -z "$1" ]; then
    docker-compose -f docker/docker-compose.yml up -d
else
    docker-compose -f docker/docker-compose.yml up -d "$1"
fi

