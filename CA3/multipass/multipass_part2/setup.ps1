# 1. Define SSH key paths
$KeyName = "id_multipass_key"
$KeyPath = "$PSScriptRoot\$KeyName" 
$CloudInitPath = "$PSScriptRoot\cloud-init.yaml"

# 2. Generates SSH keys if they do not exist
if (-not (Test-Path "$KeyPath")) {
    Write-Host "Generating SSH keys..."
    ssh-keygen -t rsa -b 2048 -f $KeyPath -N '""' 
}

# 3. Reads the public SSH key content
$PublicKeyContent = Get-Content "$KeyPath.pub" -Raw

# 4. Creates the cloud-init configuration content
$CloudInitContent = @"
#cloud-config
users:
  - default
  - name: ubuntu
    ssh_authorized_keys:
      - $PublicKeyContent
"@

# 5. Saves the cloud-init.yaml file
$CloudInitContent | Out-File -Encoding ASCII $CloudInitPath

# 6. Create persistent DB folder on host
$DB_HOST_PATH = "$PSScriptRoot\db-data"
if (!(Test-Path $DB_HOST_PATH)) {
    New-Item -ItemType Directory -Path $DB_HOST_PATH
}

# 7. Mount persistent DB folder into DB VM
multipass mount $DB_HOST_PATH multipass-db:/data


# 8. Launches VMs
multipass launch 22.04 --name multipass-app --cloud-init $CloudInitPath --network "WiFi" --cpus 1 --memory 2G --disk 5G
multipass launch 22.04 --name multipass-db --cloud-init $CloudInitPath --network "WiFi" --cpus 1 --memory 1G --disk 5G

$db_info = multipass info multipass-db --format csv | ConvertFrom-Csv
$db_ip = $db_info.IPv4

# 9. Transfers the provision files to the VMs
multipass transfer .\app-provision.sh multipass-app:/home/ubuntu/app-provision.sh
multipass transfer .\db-provision.sh multipass-db:/home/ubuntu/db-provision.sh

# 10. Executes the provision files in each machine, declaring the environment variables
multipass exec multipass-db -- env `
  DB_PATH=/data `
  bash /home/ubuntu/db-provision.sh


multipass exec multipass-app -- env `
  GIT_USERNAME=$env:GIT_USERNAME `
  GIT_TOKEN=$env:GIT_TOKEN `
  BUILD_SPRING=$env:BUILD_SPRING `
  RUN_SPRING=$env:RUN_SPRING `
  bash /home/ubuntu/app-provision.sh $db_ip



