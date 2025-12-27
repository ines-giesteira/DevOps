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

if ! command -v java >/dev/null 2>&1; then
    sudo apt-get install -y openjdk-17-jdk
fi

echo "Verifying installation"
git --version
java -version


echo "Provisioning complete!"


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



