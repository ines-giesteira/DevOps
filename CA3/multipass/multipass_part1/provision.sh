#!/bin/bash
set -e

# Setting permissions
sudo chown -R $(whoami):$(whoami) $HOME

# Environment variables state
echo "---- Environment variables received by provision.sh ----"
echo "BUILD_SPRING = ${BUILD_SPRING}"
echo "RUN_SPRING = ${RUN_SPRING}"
echo "BUILD_GRADLE = ${BUILD_GRADLE}"
echo "RUN_GRADLE = ${RUN_GRADLE}"
echo "-------------------------------------------------------------"

# Dependencies
echo "Installing necessary dependencies"
sudo apt-get update

if ! command -v java >/dev/null 2>&1; then
    sudo apt-get install -y openjdk-17-jdk
fi

if ! command -v git >/dev/null 2>&1; then
    sudo apt-get install -y git
fi

echo "Configuring JAVA_HOME"
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
export PATH=$JAVA_HOME/bin:$PATH

echo "Verifying installation"
java -version
git --version
echo "JAVA_HOME=$JAVA_HOME"

REMOTE_REP="https://$GIT_USERNAME:$GIT_TOKEN@github.com/devops2526-1252002-12519977/devops2526-1252002-1251997.git"
LOCAL_REP="/home/ubuntu/devops2526-1252002-1251997"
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

echo "Provisioning complete!"


# Spring run

if [ "$RUN_SPRING" = "true" ]; then
    cd "$SPRING_PATH"
    ./gradlew bootRun 
    echo "App running"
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
    echo "App running"
else
    echo "Skipped app running"
fi


#H2 database
mkdir -p /home/ubuntu/h2data
chmod ugo+rwx /home/ubuntu/h2data
echo "H2 persistent folder ready."



