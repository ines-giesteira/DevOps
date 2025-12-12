#!/bin/bash

set -e # If an error occurs, the script will automatically fail.


# Environment variables state
echo "---- Environment variables received by provision.sh ----"
echo "CLONE_REPO = ${CLONE_REPO}"
echo "BUILD_SPRING = ${BUILD_SPRING}"
echo "RUN_SPRING = ${RUN_SPRING}"
echo "BUILD_GRADLE = ${BUILD_GRADLE}"
echo "RUN_GRADLE = ${RUN_GRADLE}"
echo "-------------------------------------------------------------"


# Dependencies
sudo apt-get update

if ! command java -version; then
    sudo apt-get install -y openjdk-17-jdk;
fi

if ! command gradle --version; then
    sudo apt-get install -y gradle;
fi

if ! command mvn --version; then
    sudo apt-get install -y maven;
fi

if ! command git --version; then
    sudo apt-get install -y git;
fi

if ! command apache2 -v; then
    sudo apt-get install -y apache2;
fi

echo "Provisioning complete!"


REMOTE_REP="https://github.com/devops2526-1252002-1251997/devops2526-1252002-1251997.git"
LOCAL_REP="/home/vagrant/devops2526-1252002-1251997"
SPRING_PATH="$LOCAL_REP/CA2/part2"
CHAT_PATH="$LOCAL_REP/CA2/part1/gradle_basic_demo"


# Clone repository

if [ "$CLONE_REPO" = "true" ]; then
    if [ -d "$LOCAL_REP/.git" ]; then
        echo "Repository already exists"
    else
        git clone "$REMOTE_REP" "$LOCAL_REP"
        echo "Git clone done"
    fi
else
    echo "Skipped git clone"
fi

# Spring build

if [ "$BUILD_SPRING" = "true" ]; then
    cd "$SPRING_PATH"
    ./gradlew build
    echo "Build done"
else
    echo "Skipped build"
fi

# Spring run

if [ "$RUN_SPRING" = "true" ]; then
    cd "$SPRING_PATH"
    ./gradlew bootRun 
    echo "App runned"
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


#H2 database
mkdir -p /home/vagrant/h2data
chmod ugo+rwx /home/vagrant/h2data
echo "H2 persistent folder ready."



