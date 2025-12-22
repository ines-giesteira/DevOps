#!/bin/bash

set -e # If an error occurs, the script will automatically fail.


#H2 database
mkdir -p /home/vagrant/h2data
chmod ugo+rwx /home/vagrant/h2data
echo "H2 persistent folder ready."


# Download H2 
if [ ! -f h2.jar ]; then
  wget https://repo1.maven.org/maven2/com/h2database/h2/2.2.224/h2-2.2.224.jar -O /vagrant_data/h2db/h2.jar
  echo "H2 database download done"
fi

#Server Mode
cd /vagrant_data/h2db

java -jar h2.jar -tcp -tcpAllowOthers -tcpPort 9092
-baseDir /home/vagrant/h2data
