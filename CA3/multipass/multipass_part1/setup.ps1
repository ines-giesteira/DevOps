# 1. Creates persistent folder for DB on host
$DB_HOST_PATH = "$PWD\db-data"
if (!(Test-Path $DB_HOST_PATH)) {
    New-Item -ItemType Directory -Path $DB_HOST_PATH
}

# 2. Launches VM
multipass launch 22.04 --name ca3-part1 --network WiFi 

# 3. Mounts persistent DB folder into VM
multipass mount $DB_HOST_PATH ca3-part1:/data

# 4. Transfers the provision file to the VM
multipass transfer .\provision.sh ca3-part1:/home/ubuntu/provision.sh

# 5. Executes the provision file, declaring the environment variables
multipass exec ca3-part1 -- bash -c @"
export GIT_USERNAME="$env:GIT_USERNAME"
export GIT_TOKEN="$env:GIT_TOKEN"
export BUILD_SPRING="$env:BUILD_SPRING"
export RUN_SPRING="$env:RUN_SPRING"
export DB_PATH="/data"

bash /home/ubuntu/provision.sh
"@


