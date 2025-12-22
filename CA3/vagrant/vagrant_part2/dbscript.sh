#!/bin/bash
set -e

# Dependencies
sudo apt-get update

if ! command -v git >/dev/null 2>&1; then
    sudo apt-get install -y git
fi

if ! command -v java >/dev/null 2>&1; then
    sudo apt-get install -y openjdk-17-jre
fi

echo "Java version:"
java -version

# H2 persistent directory 
mkdir -p /vagrant_data/h2db
chmod ugo+rwx /vagrant_data/h2db
echo "H2 persistent folder ready."

# Download H2
if [ ! -f /vagrant_data/h2db/h2.jar ]; then
  wget https://repo1.maven.org/maven2/com/h2database/h2/2.2.224/h2-2.2.224.jar \
       -O /vagrant_data/h2db/h2.jar
  echo "H2 database download done"
fi

# Run H2 in server + web mode
cd /vagrant_data/h2db

java -jar h2.jar \
  -tcp \
  -tcpAllowOthers \
  -tcpPort 9092 \
  -web \
  -webAllowOthers \
  -webPort 8082 \
  -baseDir /vagrant_data/h2db
