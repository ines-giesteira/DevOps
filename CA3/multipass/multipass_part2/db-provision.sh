#!/bin/bash
set -e

# Dependencies
sudo apt-get update

if ! command -v java >/dev/null 2>&1; then
    sudo apt-get install -y openjdk-17-jdk
fi


# H2 persistent directory
mkdir -p /home/ubuntu/h2db
chmod ugo+rwx /home/ubuntu/h2db
echo "H2 persistent folder ready"

# Download H2
if [ ! -f /home/ubuntu/h2db/h2.jar ]; then
  wget https://repo1.maven.org/maven2/com/h2database/h2/2.2.224/h2-2.2.224.jar \
       -O /home/ubuntu/h2db/h2.jar
  echo "H2 database download done"
fi

# Run H2 in server + web mode
cd /home/ubuntu/h2db
#java -jar /home/ubuntu/h2db/h2.jar \
sudo ufw allow 9092/tcp
sudo ufw allow 8082/tcp

nohup java -cp h2*.jar org.h2.tools.Server \
  -tcp -tcpAllowOthers -tcpPort 9092 \
  -web -webAllowOthers -webPort 8082 \
  -baseDir /home/ubuntu/h2db \
  > /home/ubuntu/h2db/h2.log 2>&1 &


# Waits or process to start and checks if it is running
H2_PID=$!

sleep 30

if ps -p $H2_PID > /dev/null; then
    echo "Server ready (PID: $H2_PID)"
else
    echo "Server failed to start"
    exit 1
fi

