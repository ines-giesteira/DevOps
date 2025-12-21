#!/bin/bash

set -e # If an error occurs, the script will automatically fail.


#H2 database
mkdir -p /home/vagrant/h2data
chmod ugo+rwx /home/vagrant/h2data
echo "H2 persistent folder ready."
