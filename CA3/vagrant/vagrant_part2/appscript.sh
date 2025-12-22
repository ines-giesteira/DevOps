#!/bin/bash


set -e # If an error occurs, the script will automatically fail.


# Environment variables state
echo "---- Environment variables received by provision.sh ----"
echo "BUILD_SPRING = ${BUILD_SPRING}"
echo "RUN_SPRING = ${RUN_SPRING}"
echo "BUILD_GRADLE = ${BUILD_GRADLE}"
echo "RUN_GRADLE = ${RUN_GRADLE}"
echo "-------------------------------------------------------------"

# Dependencies

sudo apt-get update

if ! command -v git >/dev/null 2>&1; then
    sudo apt-get install -y git;
fi

echo "Verifying installation"
git --version


REMOTE_REP="https://$GIT_USERNAME:$GIT_TOKEN@github.com/devops2526-1252002-12519977/devops2526-1252002-1251997.git"
LOCAL_REP="/home/vagrant/devops2526-1252002-1251997"
SPRING_PATH="$LOCAL_REP/CA2/part2"
CHAT_PATH="$LOCAL_REP/CA2/part1/gradle_basic_demo"


# Clone repository


if [ -d "$LOCAL_REP/.git" ]; then
    echo "Repository already exists"
else
    git clone "$REMOTE_REP" "$LOCAL_REP"
    echo "Git clone done"
fi

# Spring build

if [ "$BUILD_SPRING" = "true" ]; then
    cd "$SPRING_PATH"
    ./gradlew build
    echo "Build done"
else
    echo "Skipped build"
fi

# Spring run & mechanism to ensure the app VM waits for the db VM's H2 service

if [ "$RUN_SPRING" = "true" ]; then
    cd "$SPRING_PATH"

    time=0
    timeOut=60

    until nc -z 192.168.33.11 9092; do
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

# Build gradle demo

if [ "$BUILD_GRADLE" = "true" ]; then
    cd "$CHAT_PATH"
    ./gradlew build
    echo "Build done"
else
    echo "Skipped build"
fi

# Run gradle demo

if [ "$RUN_GRADLE" = "true" ]; then
    cd "$CHAT_PATH"
    ./gradlew runServer 
    echo "App runned"
else
    echo "Skipped app running"
fi