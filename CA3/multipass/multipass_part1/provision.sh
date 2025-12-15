# provision.sh
#!/bin/bash

set -e # If an error occurs, the script will automatically fail.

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