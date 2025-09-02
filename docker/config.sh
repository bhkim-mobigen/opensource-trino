#!/bin/bash

export DATA_CATALOG_SOLUTION_DATA=/DATA_CATALOG/data
export IMG_VERSION=0.5

# Check the environment variables
export_config() {
  echo "DATA_CATALOG_SOLUTION_DATA=$DATA_CATALOG_SOLUTION_DATA"
  echo "IMG_VERSION=$IMG_VERSION"
}