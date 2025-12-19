#!/bin/bash
set -e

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

echo "Provisioning complete!"

