# Launches VM
multipass launch 22.04 --name ca3-part1 --network WiFi 

# 2. Transfers the provision file to the VM
multipass transfer .\provision.sh ca3-part1:/home/ubuntu/provision.sh

# 3. Executes the provision file, declaring the environment variables
multipass exec ca3-part1 -- bash -c @"
export GIT_USERNAME="$env:GIT_USERNAME"
export GIT_TOKEN="$env:GIT_TOKEN"
export BUILD_GRADLE="$env:BUILD_GRADLE"
export RUN_GRADLE="$env:RUN_GRADLE"
export BUILD_SPRING="$env:BUILD_SPRING"
export RUN_SPRING="$env:RUN_SPRING"

bash /home/ubuntu/provision.sh
"@
