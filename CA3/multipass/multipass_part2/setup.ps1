# Launches VMs
multipass launch 22.04 --name multipass-app --network WiFi

multipass launch 22.04 --name multipass-db --network WiFi

# Transfers the provision files to the VMs
multipass transfer .\app-provision.sh multipass-app:/home/ubuntu/app-provision.sh
multipass transfer .\db-provision.sh multipass-db:/home/ubuntu/db-provision.sh

# Executes the provision files in each machine, declaring the environment variables
multipass exec multipass-db -- bash /home/ubuntu/db-provision.sh

multipass exec multipass-app -- bash -c @"
export GIT_USERNAME="$env:GIT_USERNAME"
export GIT_TOKEN="$env:GIT_TOKEN"
export BUILD_SPRING="$env:BUILD_SPRING"
export RUN_SPRING="$env:RUN_SPRING"

bash /home/ubuntu/app-provision.sh
"@



