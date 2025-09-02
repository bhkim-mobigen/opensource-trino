#!/bin/bash

if [ ! "$(ls -A /trino-server-455/etc)" ]; then
  cp -r /defaultfile/trino-server-455/etc /trino-server-455
  mkdir /trino-server-455/etc/catalog
fi

# Setting python -> python3
ln -s /usr/bin/python3.8 /usr/bin/python

/trino-server-455/bin/launcher run
