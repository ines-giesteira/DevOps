# 1. Lança a VM
multipass launch 22.04 --name ca3-part1 --network WiFi 

# 2. Envia o ficheiro diretamente (em vez de montar a pasta)
multipass transfer .\provision.sh ca3-part1:/home/ubuntu/provision.sh

# 3. Executa o script injetando as variáveis
multipass exec ca3-part1 -- bash -c `
"export GIT_USERNAME=$env:GIT_USERNAME; export GIT_TOKEN=$env:GIT_TOKEN; bash /home/ubuntu/provision.sh"
