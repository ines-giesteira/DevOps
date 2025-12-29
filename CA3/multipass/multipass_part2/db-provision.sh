#!/bin/bash
set -e

# Dependencies
sudo apt-get update

if ! command -v java >/dev/null 2>&1; then
    sudo apt-get install -y openjdk-17-jdk
fi


# H2 persistent directory (mounted from host)
mkdir -p "$DB_PATH/h2db"
chmod ugo+rwx "$DB_PATH/h2db"
echo "H2 persistent folder ready at $DB_PATH/h2db"

# Download H2
if [ ! -f "$DB_PATH/h2db/h2.jar" ]; then
  wget https://repo1.maven.org/maven2/com/h2database/h2/2.2.224/h2-2.2.224.jar \
       -O "$DB_PATH/h2db/h2.jar"
  echo "H2 database download done"
fi

# Firewall rules
sudo ufw allow 9092/tcp
sudo ufw allow 8082/tcp

# Run H2 in server + web mode
cd "$DB_PATH/h2db"

nohup java -cp h2*.jar org.h2.tools.Server \
  -tcp -tcpAllowOthers -tcpPort 9092 \
  -web -webAllowOthers -webPort 8082 \
  -baseDir "$DB_PATH/h2db" \
  > "$DB_PATH/h2db/h2.log" 2>&1 &

# Wait for process to start and check if it is running
H2_PID=$!

sleep 30

if ps -p $H2_PID > /dev/null; then
    echo "H2 Server ready (PID: $H2_PID)"
else
    echo "H2 Server failed to start"
    exit 1
fi