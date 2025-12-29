#!/bin/bash

set -e # If an error occurs, the script will automatically fail.

# Environment variables state
echo "---- Environment variables received by provision.sh ----"
echo "GIT_USERNAME=${GIT_USERNAME}"
echo "GIT_TOKEN=${#GIT_TOKEN} chars"
echo "BUILD_SPRING = ${BUILD_SPRING}"
echo "RUN_SPRING = ${RUN_SPRING}"
echo "-------------------------------------------------------------"

# Dependencies

sudo apt-get update

if ! command -v git >/dev/null 2>&1; then
    sudo apt-get install -y git;
fi

if ! command -v java >/dev/null 2>&1; then
    sudo apt-get install -y openjdk-17-jdk
fi

echo "Verifying installation"
git --version
java -version


REMOTE_REP="https://$GIT_USERNAME:$GIT_TOKEN@github.com/devops2526-1252002-12519977/devops2526-1252002-1251997.git"
LOCAL_REP="/home/ubuntu/devops2526-1252002-1251997"
SPRING_PATH="$LOCAL_REP/CA2/part2"


# Clone repository


if [ -d "$LOCAL_REP/.git" ]; then
    echo "Repository already exists"
else
    git clone "$REMOTE_REP" "$LOCAL_REP"
    echo "Git clone done"
fi

DB_IP=$1

echo "DB_IP=${DB_IP}"

PROP_FILE="/home/ubuntu/devops2526-1252002-1251997/CA2/part2/app/src/main/resources/application.properties"

cat <<EOT > "$PROP_FILE"
spring.datasource.url=jdbc:h2:tcp://${DB_IP}:9092/h2db
spring.datasource.username=sa
spring.datasource.password=
spring.datasource.driver-class-name=org.h2.Driver

spring.jpa.hibernate.ddl-auto=update
spring.jpa.database-platform=org.hibernate.dialect.H2Dialect

server.address=0.0.0.0
server.port=8080

app.version=@version@
app.buildDate=@timeStamp@
EOT

# Spring build

if [ "$BUILD_SPRING" = "true" ]; then
    echo "Starting Spring build..."
    cd "$SPRING_PATH"
    ./gradlew build
    echo "Build done"
else
    echo "Skipped build"
fi

# Spring run & mechanism to ensure the app VM waits for the db VM's H2 service

if [ "$RUN_SPRING" = "true" ]; then
    echo "Starting Spring Boot application..."
    cd "$SPRING_PATH"

    time=0
    timeOut=60

    until nc -z multipass-db 9092; do
        if [ $time -ge $timeOut ]; then
            echo "H2 Database not available after $timeOut seconds"
            exit 1
        fi
        echo "Waiting for H2 database..."
        sleep 2
        time=$((time+1))
    done

    ./gradlew bootRun
    echo "Spring Boot application started"
else
    echo "Skipped Spring run"
fi
