# CA3

Este trabalho prático (CA3) tem como objetivo consolidar os conhecimentos sobre virtualização através da implementação de ambientes de desenvolvimento automatizados para as aplicações desenvolvidas anteriormente (CA2).

## Índice

* [Vagrant](#vagrant)
  * [1. Introdução ao Vagrant](#1-introdução-ao-vagrant)
  * [2. Conceitos Fundamentais do Vagrant](#2-conceitos-fundamentais-do-vagrant) 
    * [2.1 Vagrantfile](#21-vagrantfile)
    * [2.2 Boxes](#22-boxes)
    * [2.3 Providers](#23-providers)
    * [2.4 Provisionamento](#24-provisionamento)
    * [2.5 Variáveis de ambiente](#25-variáveis-de-ambiente)
    * [2.6 Pastas sincronizadas](#26-pastas-sincronizadas)
    * [2.7 Rede e encaminhamento de portos](#27-rede-e-encaminhamento-de-portas)
    * [2.8 Ambientes Multi-Máquina (Multi-Machine)](#28-ambientes-multi-máquina-multi-machine)
    * [2.9 Acesso SSH e segurança](#29-acesso-ssh-e-segurança)
    * [2.10 Infrastructure as Code (IaC)](#210-infrastructure-as-code-iac) 
  * [3. Parte 1](#parte-1)
    * [3.1 Criação da máquina virtual utilizando Vagrant](#31-criação-da-máquina-virtual-utilizando-vagrant)
    * [3.2 Clonagem do repositório dentro da máquina virtual](#32-clonagem-do-repositório-dentro-da-máquina-virtual)
    * [3.3 Interação com aplicações](#33-interação-com-aplicações)
      * [3.3.1 Gradle demo](#331-gradle-demo)
      * [3.3.2 Spring app](#332-spring-app)
    * [3.4 Automatização do cloning, building e arranque das aplicações](#34-automatização-do-cloning-building-e-arranque-das-aplicações)
      * [3.4.1 Vagrantfile](#341-vagrantfile)
      * [3.4.2 Provision.sh](#342-provisionsh)
        * [3.4.2.1 Declaração dos Paths](#3421-declaração-dos-paths)
        * [3.4.2.2 Estado das variáveis de ambiente](#3422-estado-das-variaveis-de-ambiente)
        * [3.4.2.3 Clonagem do repositório](#3423-clonagem-do-repositório)
        * [3.4.2.4 Spring build](#3423-spring-build)
        * [3.4.2.5 Spring run](#3423-spring-run)
        * [3.4.2.6 Gradle demo build](#3423-gradle-demo-build)
        * [3.4.2.7 Run Gradle demo](#3424-run-gradle-demo)
    * [3.5 Persistência da base de dados H2](#35-persistência-da-base-de-dados-h2)
      * [3.5.1 Pasta sincronizada para persistência](#351-pasta-sincronizada-para-persistência)
      * [3.5.2 Preparação da pasta no provisionamento](#352-preparação-da-pasta-no-provisionamento)
      * [3.5.3 Configuração da H2 para armazenamento em disco](#353-configuração-da-h2-para-armazenamento-em-disco)
  * [4. Parte 2](#4-parte-2)
    * [4.1 Arquitetura da solução](#41-arquitetura-da-solução)
    * [4.2 Configuração do Vagrantfile](#42-configuração-do-vagrantfile)
      * [4.2.1 Configuração da Máquina Virtual da Base de Dados (DB VM)](#421-configuração-da-máquina-virtual-da-base-de-dados-db-vm)
      * [4.2.2 Máquina Virtual da Aplicação (APP VM)](#422-máquina-virtual-da-aplicação-app-vm)
    * [4.3 Base de dados em Server Mode](#43-base-de-dados-em-server-mode)
      * [4.3.1 Comunicação Cliente-Servidor via JDBC](#431-comunicação-clienteservidor-via-jdbc)
      * [4.3.2 Provisionamento da Máquina Virtual da Base de Dados](#4z32-provisionamento-da-máquina-virtual-da-base-de-dados)
      * [4.3.3 Criação Inicial da Base de Dados](#433-criação-inicial-da-base-de-dados)
      * [4.3.4 Provisionamento da Máquina Virtual da Aplicação](#434-provisionamento-da-máquina-virtual-da-aplicação)
      * [4.3.5 Verificação da Ligação App ↔ Base de Dados](#435-verificação-da-ligação-app--base-de-dados)
    * [4.4 Alocação de Recursos das Máquinas Virtuais](#44-alocação-de-recursos-das-máquinas-virtuais)
    * [4.5 Verificação de Disponibilidade da Base de Dados no Arranque da Aplicação](#45-verificação-de-disponibilidade-da-base-de-dados-no-arranque-da-aplicação)
      * [4.5.1 Implementação do Startup Check](#451-implementação-do-startup-check)
    * [4.6 Configuração e Acesso SSH](#46-configuração-e-acesso-ssh)
* [Alternativa](#alternativa)
* [Multipass](#multipass)
  * [1. Introdução ao Multipass](#1-introdução-ao-multipass)
  * [2. Conceitos Fundamentais do Multipass](#2-conceitos-fundamentais-do-multipass)
    * [2.1 Instâncias](#21-instâncias)
    * [2.2 Imagens base (Images)](#22-imagens-base-images)
    * [2.3 Provisionamento](#23-provisionamento-1)
    * [2.4 Rede](#24-rede)
    * [2.5 Pastas partilhasas (Mounts)](#25-pastas-partilhadas-mounts)
    * [2.6 Acesso SSH](#26-acesso-ssh)
    * [2.7 Instâncias efémeras e reutilização](#27-instâncias-efémeras-e-reutilização)
    * [2.8 Simplicidade e reproducibilidade](#28-simplicidade-e-reproducibilidade)
  * [3. Parte 1](#3-parte-1-1)
    * [3.1 Criação e configuração da VM com Multipass](#31-criação-e-configuração-da-vm-com-multipass)
    * [3.2 Clone do repositório e execução das aplicações dentro da VM](#32-clone-do-repositório-e-execução-das-aplicações-dentro-da-vm)
    * [3.3 Comunicação com o host](#33-comunicação-com-o-host)
      * [3.3.1 Spring app](#331-spring-app)
      * [3.3.2 Gradle demo](#332-gradle-demo)
    * [3.4 Automatização do cloning, building e arranque das aplicações](#34-automatização-do-cloning-building-e-arranque-das-aplicações)
      * [3.4.1 Setup.ps1](#341-setupps1)
      * [3.4.2 Provision.sh](#342-provisionsh)
    * [3.5 Persistência da base de dados H2](#35-persistência-da-base-de-dados-h2)
  * [4. Parte 2](#parte-2-1)
    * [4.1 Configuração do setup.ps1](#41-configuração-do-setupps1)
      * [4.1.1 Alocação de recursos](#411-alocação-de-recursos)
    * [4.2 Máquina Virtual da Base de Dados](#42-máquina-virtual-da-base-de-dados)
      * [4.2.1 Base de dados em Server Mode](#421-base-de-dados-em-server-mode)
    * [4.3 Máquina Virtual da Aplicação](#43-máquina-virtual-da-aplicação)
      * [4.3.1 Startup Check](#431-startup-check)
    * [4.4 Configuração e Acesso SSH](#44-configuração-e-acesso-ssh)
      * [4.4.1 Script setup](#441-script-setup)
      * [4.4.2 Acesso por SSH](#442-acesso-por-ssh)
* [Autoavaliação](#autoavaliação)


---

# Vagrant

## 1. Introdução ao Vagrant

O Vagrant é uma ferramenta amplamente utilizada na área de DevOps para a criação e gestão de ambientes de desenvolvimento virtualizados de forma simples, reprodutível e automatizada. Através do uso de máquinas virtuais e de ficheiros de configuração declarativos, o Vagrant permite garantir que todos os membros de uma equipa trabalham em ambientes consistentes, reduzindo problemas relacionados com diferenças de configuração entre sistemas.

Neste trabalho, o Vagrant é utilizado para automatizar a criação de um ambiente de desenvolvimento baseado em Linux, recorrendo a uma máquina virtual Ubuntu. O ambiente é configurado através de um Vagrantfile, onde são definidas as características da máquina virtual, o encaminhamento de portas, as pastas sincronizadas e o processo de provisionamento.

O provisionamento é realizado através de um script shell, responsável pela instalação das dependências necessárias, clonagem do repositório do projeto, compilação e execução das aplicações, bem como pela configuração de mecanismos de persistência de dados. A utilização de variáveis de ambiente permite controlar dinamicamente o comportamento do provisionamento, tornando o processo flexível e adaptável a diferentes cenários de execução.

Desta forma, o Vagrant assume um papel central na automatização do ambiente de desenvolvimento, contribuindo para a reprodutibilidade, escalabilidade e eficiência do processo de desenvolvimento e validação das aplicações.

## 2. Conceitos fundamentais do Vagrant

Para uma utilização eficaz do Vagrant, é importante compreender alguns conceitos fundamentais que estão na base do seu funcionamento e que influenciam diretamente a forma como os ambientes virtuais são criados e geridos.

### 2.1 Vagrantfile

O `vagrantfile` é o ficheiro central de configuração do Vagrant. Escrito em Ruby, define de forma declarativa todas as características do ambiente virtual, incluindo:

- A box utilizada como base da máquina virtual;

- As configurações de rede e encaminhamento de portas;

- As pastas sincronizadas entre o host e a máquina virtual;

- O tipo de provider utilizado (por exemplo, VirtualBox);

- Os mecanismos de provisionamento.

Este ficheiro permite garantir que o ambiente pode ser recriado de forma consistente em qualquer máquina.

### 2.2 Boxes

As boxes são imagens base de máquinas virtuais utilizadas pelo Vagrant. Contêm um sistema operativo pré-configurado e servem como ponto de partida para a criação da VM. A utilização de boxes padronizadas, como a bento/ubuntu-22.04, permite acelerar a criação de ambientes e assegurar compatibilidade entre diferentes sistemas.

### 2.3 Providers

Os providers são os responsáveis por executar a máquina virtual. O Vagrant suporta vários providers, sendo o VirtualBox um dos mais utilizados. O provider define aspetos como a alocação de recursos (memória, CPU) e a forma como a VM é gerida no sistema anfitrião.

### 2.4 Provisionamento

O provisionamento corresponde ao processo de configuração automática da máquina virtual após o seu arranque. Pode ser realizado através de scripts shell ou ferramentas de configuração mais avançadas, como Ansible ou Puppet.
Neste trabalho, o provisionamento é utilizado para:

- Instalar dependências;

- Configurar serviços;

- Clonar repositórios;

- Compilar e executar aplicações.

### 2.5 Variáveis de ambiente

O Vagrant permite a passagem de variáveis de ambiente do sistema anfitrião para a máquina virtual. Este mecanismo é particularmente útil para controlar o comportamento do provisionamento sem necessidade de alterar o código, tornando o processo mais flexível e reutilizável.

### 2.6 Pastas sincronizadas

As pastas sincronizadas permitem a partilha de ficheiros entre o host e a máquina virtual. São frequentemente utilizadas para:

- Partilhar código-fonte;

- Garantir persistência de dados;

Neste projeto, esta funcionalidade foi essencial para assegurar a persistência da base de dados H2.

### 2.7 Rede e encaminhamento de portas

O Vagrant permite configurar redes virtuais e encaminhamento de portas, possibilitando o acesso a serviços que estão a correr dentro da VM a partir do sistema anfitrião. Esta funcionalidade é essencial para testar aplicações web e serviços distribuídos em ambiente local.

### 2.8 Ambientes Multi-Máquina (Multi-Machine)

O Vagrant permite definir e controlar múltiplas máquinas virtuais a partir de um único Vagrantfile. Esta funcionalidade é fundamental para simular arquiteturas de sistemas distribuídos ou redes complexas (como uma arquitetura cliente-servidor ou microsserviços) num ambiente de desenvolvimento local. No contexto deste trabalho, este conceito é aplicado para separar a aplicação (App) da base de dados (DB), permitindo gerir o ciclo de vida e a configuração de rede de ambos os serviços de forma orquestrada, mas isolada.

### 2.9 Acesso SSH e Segurança

Por omissão, o Vagrant utiliza um par de chaves SSH "inseguro" (conhecido publicamente) para facilitar o acesso imediato à máquina virtual em ambientes de desenvolvimento rápidos. No entanto, para cenários que exigem maior segurança ou que simulam ambientes de produção, o Vagrant permite a configuração de chaves SSH personalizadas. A gestão correta destas chaves é crucial para garantir que apenas utilizadores autorizados conseguem aceder às máquinas, sendo um requisito essencial na configuração segura de infraestruturas virtuais.

### 2.10 Infrastructure as Code (IaC)

Embora o Vagrant seja uma ferramenta de virtualização, ele implementa o paradigma de Infrastructure as Code. Isto significa que toda a infraestrutura (rede, memória, CPU, software instalado) é descrita em código (no Vagrantfile e scripts de provisionamento) em vez de ser configurada manualmente. Isto garante que o ambiente é:

- Versionável: O histórico de alterações da infraestrutura fica registado no Git;

- Auditável: É possível saber exatamente como o servidor está configurado lendo o código;

- Reprodutível: Qualquer membro da equipa pode recriar o ambiente exato com um simples comando (vagrant up).


## 3. Parte 1

A primeira fase foca-se na criação de uma máquina virtual (VM) isolada para executar os projetos Gradle basic demo e Building REST services with Spring. Os principais objetivos desta etapa incluem:

- Automação: Criação de scripts de provisionamento para instalar dependências (Git, JDK, etc.) e clonar o repositório automaticamente.

- Persistência de Dados: Configuração da base de dados H2 para garantir que os dados persistem entre reinícios da VM, utilizando pastas sincronizadas entre o host e a VM.

- Interação Host-Guest: Execução do servidor na VM e interação através de clientes (browser ou consola) na máquina anfitriã

### 3.1 Criação da máquina virtual utilizando Vagrant

A partir da linha de comandos da PowerShell, foi criado um diretório vazio (`mkdir vagrant_part1`) e, nesse mesmo diretório foi utilizado o comando `vagrant init`. Este comando permitiu a criação do ficheiro `vagrantfile`.

![vagrant_init_output](imagens/vagrant_init_output.png)

Antes de arrancar a VM, o Vagrantfile foi editado de forma a definir a box a utilizar e a estabelecer uma pasta partilhada com o host.

![vagrant_box](imagens/vagrant_box.png)

![vagrant_folder](imagens/vagrant1_sharedfolder.png)

Descrição dos elementos:
```
- config.vm.box: Define a imagem base a utilizar para a VM

- bento: Fornecedor da box

- ubutu-22.04: sistema operacional da VM já configurado

- config.vm.synced_folder: Identifica a pasta do anfitrião (./shared_folder) que corresponderá à pasta partilhada com a VM (/vagrant_data)
```

Para automatizar a instalação de dependências dos projetos, criamos o seguinte script, o qual foi adicionado como "path" na secção de provisionamento do `Vagrantfile`.

![shell_script](imagens/shell_script.png)


* As dependências selecionadas foram Git e Java, de forma a permitir a clonagem do repositório dentro da máquina e a execução das aplicações. 

* A estrutura "if... then", garante que a instalação das dependências ocorre apenas no caso de estas não terem sido previamente instaladas e a expressão `>/dev/null 2>&1` silencia a execução do comando que procura as dependências, evitando que sejam mostradas mensagens de erro.

No bloco de provisionamento, foi então incluída a opção `path`, permitindo definir um ficheiro de script em vez de manter as configurações `inline` no próprio `Vagrantfile`.

![path_provision.sh](imagens/vagrantfile_part1_provision_path.png)


De seguida, utilizou-se `vagrant up` para arrancar a máquina virtual. Como esta foi a primeira vez que a máquina arrancou, a secção de provisioning foi automaticamente executada, não sendo necessário especificar este passo no comando utilizado.

Fez-se login na VM com o comando `vagrant ssh`: 

![vagrantssh1](imagens/vagrantssh_part1.png)


Para verificar a correta instalação das dependências (apesar de, à partida, esta informação já estar assegurada no ficheiro de provision), utilizou-se `java -version && git --version`.

![versions](imagens/version_dependencias.png)

### 3.2 Clonagem do repositório dentro da máquina virtual

Para clonar o repositório, utilizou-se dentro da VM:

```
git clone https://github.com/devops2526-1252002-12519977/devops2526-1252002-1251997.git
```

Foram introduzidos o username e token e, poucos momentos depois, passou a ser possível aceder ao nosso repositório a partir da máquina virtual criada.

![clone](imagens/clone_vagrant.png)

### 3.3 Interação com aplicações

De forma a tornar possível a interação entre a VM e o host aquando da execução das aplicações, foi necessário configurar o encaminhamento de portos entre a máquina anfitriã e a VM (port forwarding).

![port_forwarding](imagens/port_forwarding_v1.png)

Descrição dos elementos:
```
- config.vm.network "forwarded port": Cria uma definição relativamente à rede para a VM, neste caso de encaminhamento dos portos indicadas

- guest: <porto>: identifica o porto da VM a utilizar

- host: <porto>: identifica o porto do host que é utilizado para aceder ao porto da VM
```


#### 3.3.1 Gradle demo
 Neste caso, editámos o Vagrantfile, permitindo o mapeamento do porto 59001 no host para o porto 59001 na VM.

Após esta configuração, podemos então executar o servidor (`./gradlew runServer`) e o cliente (`./gradlew runClient`) em diferentes máquinas.

* Quando corremos o servidor na VM e o cliente no host, o servidor arranca sem problemas na VM e a janela de chat abre no host, tal como esperado.

* Contudo, quando corremos o servidor no host, não é possível executar o cliente na VM, visto que esta não possui um graphical user interface (GUI), razão pela qual a janela da aplicação não consegue abrir.
  
  ![runclient_error](imagens/runClient_vm(error).png)

#### 3.3.2 Spring app
Tal como para a aplicação anterior, foi necessário mais uma vez configurar port forwarding, neste caso entre a porta 8080 do host e 8080 da máquina virtual.

Utilizando `./gradlew bootRun`:

![springboot_vagrant](imagens/curllocalhost.png)



### 3.4 Automatização do cloning, building e arranque das aplicações

De forma a automatizar o processo de configuração das aplicações dentro da máquina virtual, foi utilizado um script de provisionamento em shell em conjunto com variáveis de ambiente.
Esta abordagem permite controlar de forma flexível quais os passos que devem ser executados durante o provisionamento, evitando a repetição desnecessária de operações como a clonagem do repositório ou a recompilação das aplicações.

#### 3.4.1 Vagrantfile

No ficheiro `vagrantfile`, foram decladaradas as variáveis de ambiente.

Foram definidas as seguintes variáveis de ambiente:


![Vagrant](imagens/variaveisAmbiente.png)

Descrição dos elementos:
```
- config.vm.provision "shell": Define um provisionador do tipo shell, permitindo executar um script Bash para instalar dependências, clonar repositórios, compilar projetos e iniciar serviços automaticamente na VM.

- s.env: Este bloco define um conjunto de variáveis de ambiente que são passadas para o script provision.sh. Estas variáveis permitem controlar o comportamento do provisionamento sem necessidade de alterar o código do script.

- BUILD_SPRING: Indica se o projeto Spring Boot deve ser compilado durante o provisionamento (true ou false).

- RUN_SPRING: Controla se a aplicação Spring Boot deve ser iniciada automaticamente após o build.

- BUILD_GRADLE: Define se o projeto baseado em Gradle deve ser compilado durante o provisionamento.

- RUN_GRADLE: Indica se a aplicação Gradle deve ser executada automaticamente.

- Valores por defeito (|| "false"): Caso as variáveis não estejam definidas no sistema anfitrião, assumem o valor "false", garantindo um comportamento previsível e seguro.

- GIT_USERNAME e GIT_TOKEN: Utilizados para autenticação no GitHub durante o processo de clonagem do repositório privado dentro da máquina virtual, evitando pedidos interativos de credenciais.
Estas variáveis devem ser declaradas no sistema anfitrião como variáveis de ambiente persistentes, por exemplo no PowerShell, recorrendo ao comando: <setx NOME_VARIAVEL "VALOR_VARIAVEL">

- s.path = "provision.sh": Especifica o script de provisionamento que será executado dentro da VM. Este script contém toda a lógica de instalação de dependências, clonagem do repositório, build e execução das aplicações, utilizando as variáveis de ambiente definidas anteriormente.
```

#### 3.4.2 Provision.sh

O script provision.sh contém a lógica de automatização da clonagem, compilação e arranque das aplicações.

#### 3.4.2.1 Declaração dos Paths

No início do script provision.sh foram definidas variáveis responsáveis por centralizar os caminhos do repositório remoto, do repositório local e das aplicações a configurar.
Esta abordagem melhora a legibilidade do script, facilita a manutenção e evita a repetição de caminhos ao longo do processo de provisionamento.

![Vagrant](imagens/PathsVagrant.png)


As seguintes variáveis foram declaradas:
```
- REMOTE_REP: contém o URL do repositório remoto do grupo no GitHub. Esta variável é utilizada durante o processo de clonagem do projeto para a máquina virtual.

- LOCAL_REP: define o diretório local, dentro da máquina virtual, onde o repositório será clonado. 

- SPRING_PATH: indica o caminho para a aplicação Building REST services with Spring, desenvolvida na unidade curricular anterior. Este caminho é utilizado para executar as operações de compilação e arranque da aplicação Spring Boot.

- CHAT_PATH: define o caminho para a aplicação de demonstração baseada em Gradle (Gradle basic demo). Esta variável é utilizada para executar o build e a execução da aplicação de chat.
```


#### 3.4.2.2 Estado das variaveis de ambiente

No início do script de provisionamento, é apresentada no terminal a listagem do estado das variáveis de ambiente recebidas pelo provision.sh. Esta informação tem como objetivo facilitar a validação do comportamento do provisionamento e apoiar a fase de debug.

![Clonagem](imagens/variaveisVagrant.png)

#### 3.4.2.3 Clonagem do repositório

A clonagem do repositório é controlada pela verificação da existência do diretório .git no caminho de destino. Este mecanismo permite evitar clonagens repetidas sempre que o provisionamento é executado, garantindo que o repositório só é clonado caso ainda não exista localmente.

![Vagrant](imagens/clonagemrep2.png)

Descrição dos elementos:
```
[ -d "$LOCAL_REP/.git" ] – verifica se o repositório já existe localmente, testando a presença do diretório .git.

git clone "$REMOTE_REP" "$LOCAL_REP" – clona o repositório remoto definido em REMOTE_REP para o diretório local definido em LOCAL_REP.
```

No PowerShell, a verificação da clonagem ocorre durante a execução do comando `vagrant provision`, que volta a correr o script de provisionamento.

Output obtido:

![Clonagem](imagens/gitclonevagrant.png)

Neste caso, o repositório ainda não existia no diretório de destino, pelo que foi realizada a clonagem.

Quando o diretório já contém o repositório, é apresentado o seguinte output, indicando que a clonagem foi ignorada:

![Clonagem](imagens/outputClone.png)


#### 3.4.2.3 Spring build

A compilação da aplicação Spring Boot é controlada pela variável de ambiente BUILD_SPRING.

![Spring](imagens/springbuild.png)

Quando BUILD_SPRING=true, o script acede ao diretório da aplicação Spring Boot e executa o comando ./gradlew build, responsável pela compilação do projeto.

Quando BUILD_SPRING=false, a fase de compilação é ignorada, evitando recompilações desnecessárias.

Para ativar a compilação da aplicação Spring Boot, devem ser executados os seguintes comandos na pasta onde se encontra o `vagrantfile`:

```
$env:BUILD_SPRING="true"

vagrant provision
```

Output obtido:

![Spring](imagens/outputspring11.png)

![Spring](imagens/outputspring2.png)


Durante o provisionamento:

- O script recebeu corretamente o estado das variáveis de ambiente, com BUILD_SPRING=true e todas as restantes desativadas;

- A aplicação Spring Boot foi compilada com sucesso utilizando o Gradle Wrapper (./gradlew build);

- Todas as tarefas de build foram concluídas sem erros;


#### 3.4.2.3 Spring run

A execução da aplicação Spring Boot é controlada pela variável de ambiente RUN_SPRING.

![Spring](imagens/runspring.png)

Após definir a variável no PowerShell e executar o provisionamento:

```
$env:RUN_SPRING="true"

vagrant provision
```
Output obtido:

![Spring](imagens/runspringoutput11.png)


Após a execução do provisionamento com a variável de ambiente RUN_SPRING=true, a aplicação Spring Boot é iniciada dentro da máquina virtual e fica disponível para acesso a partir do sistema anfitrião (host).

A comunicação entre o host e a máquina virtual é realizada através de port forwarding, configurado no `vagrantfile`, que encaminha a porta 8080 da VM para a porta 8080 do host.

No caso específico desta aplicação, é possível validar o funcionamento acedendo diretamente a um endpoint REST, por exemplo:
```
http://localhost:8080/employees
```
![Spring](imagens/http.png)


Durante o processo:

- O script de provisionamento recebeu corretamente o estado das variáveis de ambiente, com RUN_SPRING=true;

- A aplicação Spring Boot foi iniciada com sucesso utilizando os artefactos já compilados;

- As restantes etapas do provisionamento foram corretamente ignoradas;


#### 3.4.2.3 Gradle demo build

A compilação da aplicação de demonstração baseada em Gradle é controlada pela variável de ambiente BUILD_GRADLE.

No script de provisionamento, esta etapa é executada apenas quando a variável está definida como true.

![Gradle](imagens/buildgradle.png)

Para ativar a compilação da aplicação Gradle, devem ser executados os seguintes comandos na pasta onde se encontra o `vagrantfile`:

```
$env:BUILD_GRADLE="true"

vagrant provision
```
Output obtido:

![Gradle](imagens/outputgradle11.png)

![Gradle](imagens/outputgradle2.png)

Durante o provisionamento:

- A variável de ambiente BUILD_GRADLE é passada para o script provision.sh;

- O script executa a fase de build da aplicação Gradle;

- As restantes etapas do provisionamento são ignoradas, caso não estejam ativadas.


#### 3.4.2.4 Run Gradle demo

A execução da aplicação de demonstração em Gradle é controlada pela variável de ambiente RUN_GRADLE.

No script de provisionamento, esta etapa é executada apenas quando a variável está definida como true.

![Gradle](imagens/rungradle.png)


Para executar a aplicação Gradle a partir do PowerShell, devem ser utilizados os seguintes comandos:
```
$env:RUN_GRADLE="true"

vagrant provision
```
Output gerado:

![Gradle](imagens/outputrungradle11.png)

![Gradle](imagens/outputrungradle12.png)

A aplicação Gradle demo utiliza uma arquitetura cliente–servidor.

O servidor é executado dentro da máquina virtual através da task runServer, ficando à escuta na porta 59001.

![Gradle](imagens/runServerVagrant.png)

O cliente é executado no sistema anfitrião através da task runClient, ligando-se ao servidor através da porta encaminhada pelo Vagrant.

![Gradle](imagens/runClientPS.png)

![Gradle](imagens/chatVagrant.png)

### 3.5 Persistência da base de dados H2

Tem como o objetivo de garantir que a base de dados H2 mantém os dados mesmo após reinícios da máquina virtual, utilizando armazenamento em disco num diretório sincronizado entre o host e a VM.

Por defeito, a H2 é frequentemente usada em modo in-memory, o que faz com que todos os dados sejam perdidos quando a aplicação é reiniciada. 

#### 3.5.1 Pasta sincronizada para persistência

No `vagrantfile`, foi definida uma pasta sincronizada entre o host e a máquina virtual, destinada ao armazenamento persistente da base de dados H2:

![Database](imagens/vfdatabase.png)

```
- ./h2data → diretório no sistema anfitrião (host)

- /vagrant_data/h2db → diretório dentro da máquina virtual
```

Esta configuração garante que os ficheiros da base de dados H2 são armazenados no host e os dados não são perdidos quando a VM é desligada ou reiniciada.

#### 3.5.2 Preparação da pasta no provisionamento

No script provision.sh, é garantida a existência e permissões corretas da pasta destinada à base de dados:

![Database](imagens/database.png)

Esta etapa assegura que:

- A pasta de armazenamento existe

- A aplicação Spring Boot tem permissões para criar e escrever ficheiros da base de dados

#### 3.5.3 Configuração da H2 para armazenamento em disco

Para que a aplicação Spring Boot utilize a H2 em modo persistente, foi necessário alterar o ficheiro application.properties.

![Database](imagens/h2_database.png)

Explicação dos elementos:
```
- spring.datasource.url: define a localização e o modo de funcionamento da base de dados H2.

- jdbc:h2: indica que a base de dados utilizada é a H2

- file: ativa o modo de armazenamento em disco, permitindo a persistência dos dados

- /home/vagrant/h2data/: corresponde ao diretório onde os ficheiros físicos da base de dados são armazenados

- mydb: define o nome da base de dados (os ficheiros serão criados com este identificador)
```
Esta configuração garante que os dados não são perdidos quando a aplicação ou a máquina virtual é reiniciada.

```
- spring.jpa.hibernate.ddl-auto=update: define o comportamento do Hibernate relativamente à gestão do esquema da base de dados.
```

O valor update indica que o esquema da base de dados é automaticamente atualizado com base nas entidades JPA existentes

Para verificar a persistência, iniciamos a app:

```
$env:RUN_SPRING="true"

vagrant provision
```

Para validar o correto funcionamento da aplicação e da base de dados, foi enviado um pedido HTTP POST utilizando a ferramenta Postman, permitindo a inserção de dados através da API REST disponibilizada pela aplicação Spring Boot.

![Database](imagens/postmanpedido.png)

O funcionamento da aplicação pode ser confirmado acedendo diretamente ao endpoint REST /employees:

```
http://localhost:8080/employees
```

A resposta obtida demonstra que os dados foram corretamente armazenados e estão acessíveis através da aplicação.

![Database](imagens/httppostman.png)



Após a execução da aplicação Spring Boot, foi verificado o conteúdo do diretório configurado para o armazenamento persistente da base de dados H2, através da máquina virtual:

```
vagrant ssh

cd h2data

ls
```

O ficheiro apresentado corresponde ao ficheiro físico da base de dados H2.:

```
mydb.mv.db
```

![Database](imagens/h2data.png)

- O ficheiro mydb.mv.db é criado automaticamente pela H2 quando a base de dados é utilizada em modo file-based;

- A sua presença confirma que os dados estão a ser armazenados em disco;

Após reiniciar a máquina virtual e voltar a executar a aplicação, foi possível confirmar que a informação previamente inserida se manteve disponível, demonstrando que a base de dados H2 está corretamente configurada para persistência em disco.

Esta validação comprova que o requisito de persistência definido no enunciado foi integralmente cumprido.

![Database](imagens/confirmacao.png)


## 4. Parte 2
O objetivo desta parte do trabalho é configurar um ambiente virtualizado utilizando Vagrant com duas máquinas virtuais, de forma a executar uma aplicação Spring Boot ligada a uma base de dados H2 a correr em modo servidor.
Esta arquitetura permite simular um cenário realista de produção, onde a aplicação e a base de dados são executadas em servidores distintos e comunicam entre si através de uma ligação cliente–servidor.

### 4.1 Arquitetura da solução
A solução implementada é composta por duas máquinas virtuais (VMs), cada uma com responsabilidades bem definidas:

- db – responsável pela execução da base de dados H2 em modo servidor;

- app – responsável pela execução da aplicação Spring Boot.

Esta separação permite uma melhor organização da infraestrutura, promovendo modularidade, isolamento de responsabilidades e maior facilidade de manutenção.

### 4.2 Configuração do Vagrantfile
A infraestrutura da Parte 2 foi definida no ficheiro `Vagrantfile`, onde é configurado um ambiente virtualizado composto por duas máquinas virtuais: uma dedicada à aplicação Spring Boot e outra à base de dados H2.

A box utilizada para ambas as máquinas virtuais é:
```
bento/ubuntu-22.04
```

Esta box fornece um sistema operativo Linux estável e adequado para a execução de aplicações Java e serviços de base de dados.

#### 4.2.1 Configuração da Máquina Virtual da Base de Dados (DB VM)

A máquina virtual destinada à base de dados é definida no `vagrantfile` através do seguinte bloco de configuração:

![configvagrant](imagens/dbvagrantfile.png)

Cada uma destas configurações desempenha um papel específico na arquitetura da solução:

```
Identificador da VM: db
Utilizado pelo Vagrant para gerir e executar comandos específicos sobre esta máquina virtual.

Hostname: database
Permite a identificação da máquina na rede privada e suporta resolução de nomes interna.

Rede privada: 192.168.33.11
Endereço IP estático utilizado para a comunicação interna com a aplicação Spring Boot.

Encaminhamento de portas:
Porta 8082 (guest → host) para acesso ao H2 Web Console a partir do browser da máquina host.

Pasta sincronizada: ./h2data → /vagrant_data/h2db
Utilizada para armazenamento persistente dos ficheiros da base de dados H2.

Provisionamento automático: dbscript.sh
Script responsável pela instalação das dependências, download do H2 e arranque da base de dados em modo servidor.
```

Esta configuração garante que a base de dados H2 é executada como um serviço independente, com persistência de dados e comunicação segura com a aplicação.

#### 4.2.2 Máquina Virtual da Aplicação (APP VM)

A máquina virtual da aplicação é responsável pela execução da aplicação Spring Boot, funcionando como cliente da base de dados H2 a correr em modo servidor na máquina virtual da base de dados.

![configvagrant](imagens/appscriptvagrant.png)


A máquina virtual da aplicação é configurada no `vagrantfile` com as seguintes definições:

```
Identificador da VM: app
Utilizado pelo Vagrant para gerir e executar comandos específicos sobre esta máquina virtual.

Hostname: application
Permite a identificação da máquina na rede privada e facilita a comunicação com a base de dados.

Rede privada: 192.168.33.10
Endereço IP estático utilizado para a comunicação interna com a máquina virtual da base de dados.

Encaminhamento de portas
Porta 8080 (guest → host) para acesso à aplicação Spring Boot a partir do browser da máquina host.

Pasta sincronizada: ./app_folder → /vagrant
Utilizada para partilha de ficheiros entre o host e a máquina virtual da aplicação.

Provisionamento automático: appscript.sh
Script responsável por clonar o repositório, instalar dependências, compilar o projeto e iniciar a aplicação.

Variáveis de ambiente de controlo (BUILD_SPRING, RUN_SPRING)
Permitem ativar ou desativar etapas do processo de provisionamento.
```
### 4.3 Base de dados em Server Mode
De forma a cumprir os requisitos deste trabalho, a configuração foi alterada para que a base de dados H2 seja executada em modo servidor, como um processo independente numa máquina virtual dedicada.

Em modo servidor, o motor da base de dados H2 é iniciado separadamente da aplicação Spring Boot e permanece ativo mesmo que a aplicação seja reiniciada. A aplicação estabelece ligação à base de dados como cliente remoto, utilizando JDBC sobre TCP.

#### 4.3.1 Comunicação Cliente–Servidor via JDBC
A ligação da aplicação Spring Boot à base de dados H2 em modo servidor é definida no ficheiro `application.properties`, permitindo que a aplicação atue como cliente remoto de um serviço de base de dados independente.

![servermode](imagens/applicationproperties.png)

```
spring.datasource.url=jdbc:h2:tcp://192.168.33.11:9092/mydb
spring.datasource.username=sa
spring.datasource.password=

Estas propriedades configuram a ligação JDBC via TCP à máquina virtual da base de dados, utilizando o utilizador por defeito do H2 (sa) e uma password vazia.
```
```
spring.jpa.hibernate.ddl-auto=update
spring.jpa.database-platform=org.hibernate.dialect.H2Dialect

Estas opções permitem ao Hibernate criar e atualizar automaticamente o esquema da base de dados com base nas entidades JPA, garantindo compatibilidade com o H2.
```
```
spring.h2.console.enabled=true
spring.h2.console.path=/h2-console

Estas propriedades ativam o H2 Web Console, facilitando a inspeção da base de dados durante o desenvolvimento.
```
Com esta configuração, a aplicação deixa de utilizar uma base de dados em memória e passa a comunicar com o H2 em modo servidor, garantindo persistência de dados e uma arquitetura cliente–servidor conforme os requisitos do trabalho.

#### 4.3.2 Provisionamento da Máquina Virtual da Base de Dados
O provisionamento da máquina virtual da base de dados é realizado através do script `dbscript.sh`, que é executado automaticamente pelo Vagrant durante o arranque da DB VM. Este script garante que o serviço H2 fica corretamente instalado e disponível antes da aplicação Spring Boot tentar estabelecer ligação.

Durante o processo de provisionamento são realizadas as seguintes ações:

- Instalação das dependência necessária, nomeadamente o Java (OpenJDK 17), requisito para a execução do H2.

    ![servermode](imagens/jdkdb.png)

    A execução da base de dados H2 requer a presença de uma JVM, uma vez que o H2 é distribuído sob a forma de um ficheiro JAR executável. Por este motivo, durante o provisionamento da máquina virtual da base de dados é realizada a instalação do Java OpenJDK 17.

    A escolha da versão 17 do OpenJDK garante compatibilidade com a versão do H2 utilizada, bem como estabilidade e suporte a longo prazo. A instalação é efetuada apenas caso o Java não se encontre previamente instalado.

    Esta dependência é essencial para permitir o arranque correto do servidor H2 e a disponibilização do serviço de base de dados à aplicação Spring Boot.

- Criação de um diretório persistente para armazenamento dos ficheiros da base de dados

  ![servermode](imagens/diretoriopersistente.png)

- Download do ficheiro JAR da base de dados H2

  ![servermode](imagens/jarbasedados.png)

  A base de dados H2 é distribuída sob a forma de um ficheiro JAR executável, o que significa que o motor da base de dados é iniciado diretamente através da JVM, sem necessidade de um processo de instalação tradicional.

  Por este motivo, durante o provisionamento da máquina virtual da base de dados, é necessário descarregar explicitamente o ficheiro JAR do H2. Este ficheiro contém todo o código necessário para executar o servidor H2 em modo servidor e disponibilizar tanto o serviço de base de dados como o Web Console.

  No script de provisionamento, o download do ficheiro JAR é realizado apenas se este ainda não existir no diretório persistente.


- Arranque do H2 em modo servidor, com suporte para ligações remotas via TCP e acesso ao Web Console

  ![servermode](imagens/tcpmode.png)

  O H2 é iniciado em modo servidor através da execução do respetivo ficheiro JAR, utilizando as seguintes opções de configuração:

  ```
  tcp: Ativa o H2 em modo servidor, permitindo ligações remotas à base de dados através de JDBC.

  tcpAllowOthers: Autoriza ligações externas ao servidor H2, possibilitando que a aplicação Spring Boot, executada numa máquina virtual distinta, se ligue à base de dados.

  tcpPort 9092: Define a porta TCP utilizada pelo serviço H2 para aceitar ligações JDBC provenientes da aplicação.

  web: Ativa o H2 Web Console, disponibilizando uma interface gráfica para inspeção e consulta da base de dados.

  webAllowOthers: Permite o acesso ao Web Console a partir de outras máquinas, incluindo a máquina host.

  webPort 8082: Define a porta utilizada para o acesso ao H2 Web Console via browser.

  -baseDir /vagrant_data/h2db: Especifica o diretório base onde os ficheiros da base de dados são armazenados, garantindo persistência dos dados através de uma pasta sincronizada.
  ```
  
#### 4.3.3 Criação Inicial da Base de Dados
No modo servidor (TCP), o H2 restringe a criação remota de bases de dados por omissão. Para contornar esta restrição, a base de dados foi inicializada localmente através do H2 Web Console.
O H2 Web Console pode ser acedido a partir da máquina host através do endereço:
```
http://localhost:8082
```
Parâmetros de ligação utilizados:
-	JDBC URL: jdbc:h2:tcp://192.168.33.11:9092/mydb
-	User: sa
-	Password: (vazia)

![servermode](imagens/h2_console.png)

Após a primeira ligação, o ficheiro da base de dados é criado no diretório persistente:

```
mydb.mv.db
```
![servermode](imagens/vagrant_data.png)

A presença deste ficheiro confirma que a base de dados foi criada com sucesso e armazenada em disco, deixando de funcionar em modo in-memory. A partir deste momento, tanto a aplicação Spring Boot como o H2 Web Console conseguem ligar-se à base de dados sem erros, utilizando a ligação JDBC em modo servidor.

Este procedimento garante uma inicialização segura da base de dados e assegura a persistência dos dados, cumprindo os requisitos definidos para a execução do H2 em modo servidor numa arquitetura cliente–servidor.

#### 4.3.4 Provisionamento da Máquina Virtual da Aplicação
O provisionamento da máquina virtual responsável pela aplicação é orquestrado pelo script appscript.sh.

O processo de configuração divide-se nas seguintes etapas:

- Gestão de Dependências e Repositório

  O script inicia pela atualização dos pacotes do sistema e garante a instalação do Git e do Java (OpenJDK 17). A instalação do Java é um pré-requisito mandatório para a execução do Gradle Wrapper e da própria aplicação Spring Boot.
 
  ![appscript](imagens/appscriptdepend.png)


  De seguida, verifica a existência do repositório local. 
 Se a pasta do projeto já existir, o script assume que o ambiente está configurado (evitando erros de git clone duplicado). Se não existir, efetua a clonagem do repositório remoto utilizando as credenciais fornecidas via variáveis de ambiente (GIT_USERNAME, GIT_TOKEN), garantindo a segurança das credenciais que não ficam hardcoded no script.

  ![appscript](imagens/cloneappscript.png)


- Compilação Condicional (Build) 

  Através da variável de ambiente BUILD_SPRING, o script decide se deve executar a tarefa de build do Gradle.

  Se BUILD_SPRING="true", o comando ./gradlew build é executado na diretoria do projeto. Caso contrário, esta etapa é ignorada, poupando tempo em reinícios onde o código não foi alterado.

  ![appscript](imagens/buildappscript.png)

- Execução da Aplicação (Run) 

  De forma análoga, a variável RUN_SPRING controla o arranque da aplicação.
Se ativa, o comando ./gradlew bootRun é invocado para iniciar o servidor Spring Boot.

  ![appscript](imagens/runappscript.png)

#### 4.3.5 Verificação da Ligação App ↔ Base de Dados

Após a criação inicial da base de dados e a configuração da infraestrutura, foi realizada a verificação da comunicação entre a aplicação Spring Boot e a base de dados H2 em modo servidor.

Em primeiro lugar, foi executado o provisionamento da máquina virtual da base de dados, garantindo que o serviço H2 é corretamente iniciado em modo servidor:
```
vagrant provision db
```

![servermode](imagens/VagrantDB.png)



De seguida, foi executado o provisionamento da máquina virtual da aplicação, responsável por compilar e iniciar a aplicação Spring Boot apenas após a confirmação de que a base de dados se encontra disponível:
```
vagrant provision app
```
A verificação da ligação foi efetuada através do acesso aos endpoints REST disponibilizados pela aplicação, confirmando que a aplicação consegue estabelecer ligação à base de dados, persistir informação e recuperar dados armazenados.

O acesso ao endpoint:
```
http://localhost:8080/employees
```

![Spring](imagens/http.png)


Retorna uma resposta válida em formato JSON com os registos persistidos, demonstrando que:

- A aplicação Spring Boot foi iniciada corretamente

- A ligação JDBC à base de dados H2 foi estabelecida com sucesso

- As entidades JPA foram corretamente mapeadas para a base de dados

- Os dados estão a ser persistidos e recuperados a partir do H2 em modo servidor

Adicionalmente, os mesmos dados podem ser observados diretamente no H2 Web Console, através de consultas SQL. Para além da utilização de ferramentas como o Postman para interação com a API REST, é também possível inserir novos registos diretamente na base de dados através do H2 Web Console, confirmando assim a consistência e o correto funcionamento da comunicação entre a aplicação e a base de dados.

Através do Web Console, é possível executar comandos SQL manualmente. Por exemplo, a consulta:

```
SELECT * FROM EMPLOYEE;
```

permite visualizar todos os registos existentes na tabela EMPLOYEE, confirmando que os dados persistidos pela aplicação Spring Boot estão corretamente armazenados, como ilustrado na interface do console.

![Spring](imagens/H2CreateEmployee2.png)

Adicionalmente, novos registos podem ser inseridos diretamente na base de dados através de comandos SQL, como por exemplo:

```
INSERT INTO EMPLOYEE (ID, FIRST_NAME, LAST_NAME, ROLE)
VALUES (3, 'John', 'Smith', 'Software Developer');
```

![Spring](imagens/H2CreateEmployee.png)

Após a execução deste comando, o novo registo passa a estar imediatamente disponível na base de dados, sendo visível tanto no H2 Web Console como através dos endpoints REST da aplicação.

![Spring](imagens/BrowserEmployees2.png)

Este procedimento demonstra que a base de dados H2 em modo servidor aceita operações de leitura e escrita a partir de diferentes clientes, validando a consistência dos dados e o correto funcionamento da comunicação entre a aplicação Spring Boot e a base de dados.

### 4.4 Alocação de Recursos das Máquinas Virtuais
De forma a evitar estrangulamentos de desempenho e garantir o correto funcionamento da aplicação e da base de dados, foram atribuídos recursos suficientes às máquinas virtuais, nomeadamente CPU, memória e espaço em disco.

A definição destes recursos é específica do provider utilizado e foi realizada através do bloco `config.vm.provider` no ficheiro `Vagrantfile`.

![recursos](imagens/recursosvm.png)

Com esta configuração, cada máquina virtual dispõe de:

- 1024 MB de memória RAM, suficientes para a execução da aplicação Spring Boot e do servidor H2

- 2 CPUs virtuais, garantindo capacidade de processamento adequada para as operações realizadas

Relativamente ao espaço em disco, foi utilizada a capacidade padrão disponibilizada pela box base (bento/ubuntu-22.04), complementada pela utilização de pastas sincronizadas para armazenamento persistente dos dados da base de dados. Esta abordagem assegura espaço suficiente para os ficheiros da base de dados e evita limitações de armazenamento na máquina virtual.

### 4.5 Verificação de Disponibilidade da Base de Dados no Arranque da Aplicação
De forma a garantir que a aplicação Spring Boot apenas é iniciada após a base de dados H2 estar disponível, foi implementado um startup check no processo de provisionamento da máquina virtual da aplicação.

Este mecanismo é necessário porque a aplicação e a base de dados são executadas em máquinas virtuais distintas, e o arranque da APP VM pode ocorrer antes de o serviço H2 estar totalmente operacional na DB VM. Sem esta verificação, a aplicação poderia falhar ao tentar estabelecer ligação à base de dados durante o arranque.

#### 4.5.1 Implementação do Startup Check
O controlo é realizado no script `appscript.sh`, através de um ciclo que verifica periodicamente a disponibilidade do serviço H2 na máquina virtual da base de dados, utilizando a porta TCP configurada para ligações JDBC.

![check](imagens/waitingmechanism.png)

Este código realiza as seguintes ações:

- Verifica se a porta 9092 da DB VM (192.168.33.11) está aberta

- Aguarda até que o serviço H2 esteja disponível

- Repete a verificação em intervalos regulares

- Interrompe o processo caso o tempo máximo de espera seja ultrapassado

![check](imagens/WaitingDB.png)

Apenas após a confirmação de que o serviço H2 se encontra ativo, a aplicação Spring Boot é iniciada.

### 4.6 Configuração e Acesso SSH

Apesar de o Vagrant permitir aceder às máquinas virtuais via SSH através de um conjunto de chaves já atribuído à box utilizada, é possível obter maior segurança configurando um novo par de chaves. Contudo, as chaves só podem ser alteradas após o primeiro arranque da máquina (o qual, por omissão, é efetuado com as chaves inseguras). Neste sentido, o nosso objetivo foi configurar o Vagrantfile de forma a que, após o primeiro arranque, estas fossem substituídas pelo novo par.

Começámos por gerar um par de chaves personalizado utilizando o seguinte comando (não foi introduzida palavra-passe):

```
ssh-keygen -t ed25519 -f $env:USERPROFILE\.ssh\vagrant_key_ca3part2
```

![chave_criação](imagens/ssh_key_final.png)

Foram criadas chaves ED25519 pois, para a autenticação SSH no Vagrant, é recomendada a utilização destas em vez de RSA, pois oferecem um nível de segurança igual ou superior com chaves significativamente mais curtas. Além disso, o ED25519 apresenta um melhor desempenho na geração e autenticação das chaves, o que torna o processo de criação e gestão das máquinas virtuais mais rápido e eficiente. Estas chaves são atualmente recomendadas pelo OpenSSH, visto que o RSA tem vindo a ser progressivamente desencorajado devido a limitações de segurança e maior custo computacional.

Para além disso, versões recentes do OpenSSH (usadas tanto no host como nas boxes modernas, como se sucede com a que utilizamos, a Ubuntu-22.04) desativam por default algoritmos RSA mais antigos, principalmente os que são baseados em SHA-1, por serem considerados inseguros

Para confirmar o sucesso da criação da chave, verificamos se esta tinha sido adicionada ao diretório .ssh, com o comando `ls $env:USERPROFILE\.ssh`. Na lista de chaves, procurámos pela vagrant_key_ca3part2 e vagrant_key_ca3part2.pub.

Para cada uma das chaves, pública e privada, foi criada uma variável de ambiente correspondente, de forma a garantir que o mesmo script funcionaria para conjuntos de chaves criados em diferentes máquinas.

![envs](imagens/envvars.jpeg)

Após estes passos, o Vagrantfile foi configurado de forma a aceitar o novo par de chaves:

1. Dentro da secção de provision do ficheiro, foi incluída a cópia da chame pública para o diretório .ssh/authorized_keys da máquina virtual:

  ![ssh_pub_cp](imagens/copy_public_ssh.png)


2. Foram atribuídas as permissões necessárias ao diretório acima mencionado:

  ![ssh_permissoes](imagens/permissoes_ssh.png)


3. Foi introduzido um array indicativo do caminho absoluto para a chave privada, utilizando um array para permitir que, no primeiro arranque, fosse utilizada a insecure_private_key:


  ![ssh_priv_path](imagens/path_to_private_ssh.png)


A máquina foi lançada com `vagrant up` e, finalmente, utilizamos `vagrant reload --provision` para que, a partir desse momento, as chaves fossem permanentemente substituídas pelas novas (para voltar a alterar as chaves SSH, é necessário destruir a máquina e voltar a lançá-la).

Como verificação de que as chaves novas estavam, de facto, a funcionar, utilizamos o seguinte comando no host:

```
ssh -i C:\Users\rafae\.ssh\vagrant_key_ca3_part2 -p 2200 vagrant@127.0.0.1
```

Este comando permite, tal como vagrant ssh, aceder à máquina virtual. Se for pedida uma palavra-passe no acesso, poderá significar que a configuração das chaves novas não foi bem sucedida.

# Alternativa

Durante a procura por alternativas à ferramenta Vagrant, deparámo-nos com algumas ferramentas como Pulumi e Terraform. 
Contudo, apesar de também focarem IaC, não são as mais adequadas para gestão de VMs a nível local.

Adicionalmente, Multipass e Lima são alternativas mais leves e simples ao Vagrant para gestão de máquinas virtuais Linux. 
Para utilizadores de Windows, o Multipass apresenta-se como a escolha mais adequada pela sua melhor integração com o sistema operativo e facilidade de utilização.

Abaixo, segue uma tabela-resumo comparativa das principais funcionalidades do Vagrant, Multipass e Lume.

| Funcionalidade / Ferramenta | Vagrant | Multipass | Lima |
|----------------------------|---------|-----------|------|
| Objectivo principal | Definição de ambientes de desenvolvimento reprodutíveis | Criação e gestão de máquinas virtuais Linux leves | Execução de máquinas virtuais Linux em macOS (com foco em containerd/Docker) |
| Sistemas operativos suportados | Windows, macOS, Linux | Windows, macOS, Linux | macOS, Linux |
| Sistemas operativos disponíveis | Linux, BSD, Windows | Linux | Linux |
| Hipervisores | VirtualBox, VMware, Hyper-V, Parallels | Hyper-V, QEMU, VirtualBox | QEMU, VZ |
| Método de configuração | Ficheiro declarativo `Vagrantfile` (DSL em Ruby) | Interface de linha de comandos e YAML opcional | Configuração baseada em YAML |
| Mecanismos de provisionamento | Shell, Ansible, Chef, Puppet | Cloud-init | Cloud-init e scripts de shell |
| Suporte a ambientes multi-VM | Extenso | Limitado | Suporte a múltiplas instâncias |
| Capacidades de rede | Configuração avançada (encaminhamento de portas, redes privadas) | Configuração básica | Encaminhamento de portas automático e configurável |
| Partilha de ficheiros | Pastas sincronizadas | Montagens automáticas | Montagens automáticas via reverse SSHFS ou 9p |
| Adequação a Infra-estrutura como Código (IaC) | Elevada | Reduzida | Moderada |
| Acesso por SSH | Integrado | Integrado | Integrado |
| Curva de aprendizagem | Relativamente elevada | Reduzida | Reduzida a moderada |
| Limitações principais | Complexidade excessiva para cenários simples | Pouco adequado a ambientes multi-nó complexos | Focado principalmente em macOS; menos maduro que Vagrant |

Desta forma, optámos pelo Multipass, por constituir uma alternativa de implementação relativamente simples e por estar disponível para Windows, apesar de, ao contrário do Vagrant, apenas suportar a criação e gestão de máquinas virtuais Linux.

# Multipass

## 1. Introdução ao Multipass

O Multipass é uma ferramenta desenvolvida para simplificar a criação e gestão de máquinas virtuais Linux de forma rápida e leve. Esta ferramenta permite aos utilizadores arrancar instâncias Linux em sistemas Windows, macOS ou Linux sem a necessidade de configurar manualmente hipervisores complexos, razão pela qual é especialmente útil para desenvolvimento, testes e ambientes de aprendizagem.

O provisionamento pode ser realizado através de Cloud-init ou scripts shell, o qie permite instalar dependências, configurar serviços e executar aplicações automaticamente. As variáveis de ambiente podem ser passadas para controlar dinamicamente o comportamento do provisionamento, garantindo flexibilidade e reutilização dos scripts.

Desta forma, o Multipass simplifica a criação de ambientes consistentes, contribuindo para a eficiência e reprodutibilidade do desenvolvimento de aplicações, sem exigir conhecimentos avançados de virtualização.



## 2 Conceitos Fundamentais do Multipass

Para uma utilização eficaz do Multipass, é importante compreender alguns conceitos fundamentais que influenciam diretamente a criação e gestão das instâncias virtuais. 
Estes conceitos ajudam a perceber como a ferramenta simplifica o trabalho com ambientes Linux isolados, mantendo um equilíbrio entre automatização e simplicidade de uso.

### 2.1 Instâncias

No Multipass, cada máquina virtual é designada por instância. Cada instância corresponde a uma VM Linux independente, com recursos alocados de CPU, memória e disco. As instâncias são geridas a partir da linha de comandos com operações como `launch`, `stop`, `restart`, `delete` e `list`.

Cada instância funciona de forma isolada das restantes, permitindo executar diferentes serviços ou configurações em paralelo sem conflitos entre ambientes.

### 2.2 Imagens base (Images)

As instâncias são criadas a partir de imagens base, normalmente versões oficiais do Ubuntu. Estas imagens contêm um sistema operativo pré-configurado, servindo como ponto de partida para a VM. A utilização de imagens oficiais garante compatibilidade, segurança e consistência entre diferentes ambientes.
Além disso, o Multipass permite selecionar versões específicas do Ubuntu, assegurando controlo sobre o ambiente e facilitando testes em diferentes versões do sistema operativo.

### 2.3 Provisionamento

O provisionamento no Multipass é realizado, principalmente, através de Cloud-init ou scripts shell. Este processo permite:

* Instalar dependências de software;

* Configurar serviços e utilizadores;

* Clonar repositórios de código;

* Executar aplicações automaticamente.

A passagem de variáveis de ambiente e scripts de provisionamento permite automatizar a configuração de instâncias de forma flexível. Este mecanismo reduz significativamente o trabalho manual e garante que todas as instâncias seguem a mesma configuração base.

### 2.4 Rede

O Multipass cria automaticamente uma rede NAT para cada instância, permitindo aceder às máquinas a partir do sistema anfitrião. É possível definir portas específicas para acesso a serviços, mas as capacidades de configuração de rede são mais limitadas do que em ferramentas como o Vagrant.
Esta abordagem simplificada privilegia a facilidade de uso, sendo adequada para a maioria dos cenários de desenvolvimento e testes locais.

### 2.5 Pastas partilhadas (Mounts)

O Multipass permite montar pastas do sistema anfitrião nas instâncias, facilitando a partilha de código e dados entre a máquina local e a VM. Esta funcionalidade é essencial para o desenvolvimento e testes de aplicações que necessitam de persistência de dados ou integração com ficheiros locais.
As pastas montadas são atualizadas em tempo real, permitindo que alterações feitas no host sejam imediatamente refletidas na instância.

### 2.6 Acesso SSH

Cada instância do Multipass possui acesso SSH integrado. A partir da linha de comandos, é possível aceder às máquinas virtuais usando `multipass shell <nome-da-instância>`, de forma a possibilitar a gestão direta do ambiente Linux e a execução de comandos remotos.
Este acesso simplifica a administração das instâncias, dispensando configurações manuais de chaves SSH na maioria dos casos.

### 2.7 Instâncias efémeras e reutilização

O Multipass é particularmente adequado para criar instâncias rápidas e descartáveis, permitindo arrancar máquinas virtuais para testes e depois eliminá-las sem impacto sobre o sistema anfitrião. Esta abordagem simplifica o desenvolvimento experimental e evita a necessidade de limpar manualmente configurações complexas.
Ao mesmo tempo, instâncias podem ser mantidas e reutilizadas quando necessário, oferecendo flexibilidade entre ambientes temporários e persistentes.

### 2.8 Simplicidade e reprodutibilidade

Apesar de ser robusto em termos de configuração avançada de múltiplas máquinas, o Multipass garante que:

* Os ambientes Linux podem ser criados de forma rápida e consistente;

* É possível automatizar a instalação e configuração de software através de scripts;

* A reprodutibilidade do ambiente é assegurada sem necessidade de intervenção manual.

Esta combinação torna o Multipass uma ferramenta adequada tanto para utilizadores iniciantes como para cenários académicos e de desenvolvimento que exigem ambientes controlados e previsíveis.

## 3. Parte 1


### 3.1 Criação e configuração da VM com Multipass

Antes da criação da máquina virtual, foi verificada a lista de redes disponíveis no sistema, de forma a garantir a correta configuração de conectividade de rede da VM:
```
multipass networks
```

![Database](imagens/multipassnetworks.png)

De seguida, a máquina virtual foi criada utilizando o Multipass com a imagem Ubuntu 22.04 LTS, sendo-lhe atribuído o nome ca3-part1 e associada explicitamente à interface de rede Wi-Fi, através do seguinte comando:

```
multipass launch 22.04 `
  --name ca3-part1 `
  --network Wi-Fi
```

Durante a execução deste comando, o Multipass utilizou um ficheiro de configuração cloud-init.yaml, responsável pelo provisioning inicial automático da máquina virtual no momento da sua criação.

![Multipass](imagens/cloud-init.png)

Descrição dos elementos do ficheiro cloud-init.yaml:

```
#cloud-config - Esta linha indica que o ficheiro segue o formato cloud-init, permitindo que o sistema operativo execute automaticamente as instruções de configuração durante o primeiro arranque da máquina virtual.

package_update: true - Instrui o sistema a executar apt update no primeiro arranque da VM, garantindo que a lista de pacotes disponíveis está atualizada.

package_upgrade: true - Instrui o sistema a executar apt upgrade, atualizando os pacotes já instalados para as versões mais recentes disponíveis nos repositórios.
```

Após a criação e configuração da máquina virtual com o Multipass, foi utilizado o comando `multipass list` com o objetivo de verificar o estado da instância criada. Este comando permite confirmar se a máquina virtual se encontra em execução, bem como consultar informações relevantes como o endereço IP atribuído e a imagem do sistema operativo utilizada.

A listagem apresentada mostra que a máquina virtual ca3-part1 se encontra no estado Running, indicando que foi corretamente inicializada e está ativa. É também possível observar o endereço IPv4 atribuído à VM, o qual será utilizado para estabelecer comunicações de rede e testar a aplicação desenvolvida. Adicionalmente, confirma-se que a imagem em execução corresponde ao Ubuntu 22.04 LTS, conforme definido na fase de criação da máquina virtual.


![Multipass](imagens/multipasslist.png)


O acesso à máquina virtual foi feito com:

```
multipass shell ca3-part1
```

Para automatizar a configuração do ambiente, foi desenvolvido o script `provision.sh`. Este script garante que a máquina virtual possui todas as dependências necessárias de forma autónoma e segura.

O processo inicia-se com a atualização dos repositórios do sistema, seguida de uma verificação inteligente das ferramentas instaladas. O script deteta se o Git ou o Java (OpenJDK 17) estão em falta e instala-os automaticamente apenas se necessário. 

A instalação do Git é essencial para permitir a clonagem do repositório remoto para o ambiente local da VM. Já o OpenJDK 17 é um pré-requisito mandatório, pois tanto o sistema de build (Gradle Wrapper) como a própria aplicação Spring Boot dependem da Java Virtual Machine (JVM) para a compilação e execução do código.

Adicionalmente, configura as variáveis de ambiente JAVA_HOME e PATH para garantir que o sistema localiza corretamente os executáveis do Java.

Por fim, o script executa comandos de validação (-version), confirmando que o ambiente está corretamente configurado e pronto para compilar e executar a aplicação.

![Multipass](imagens/provisionMultipass.png)


Posteriormente, o ficheiro foi transferido para o interior da máquina virtual e configurado como executável:

```
multipass transfer provision.sh ca3-part1:/home/ubuntu/provision.sh

multipass exec ca3-part1 -- chmod +x /home/ubuntu/provision.sh
```

Descrição dos elementos do processo de provisioning:

```
multipass transfer provision.sh ca3-part1:/home/ubuntu/provision.sh: copia o ficheiro provision.sh do host para o interior da máquina virtual ca3-part1, colocando-o no diretório /home/ubuntu. Permite disponibilizar o script de provisioning dentro da VM para posterior execução.

multipass exec ca3-part1 chmod +x /home/ubuntu/provision.sh: executa, dentro da máquina virtual, o utilitário chmod, atribuindo permissões de execução (+x) ao ficheiro provision.sh. Este passo é necessário para que o script possa ser executado como um programa.
```

Após esta configuração, o script de provisioning foi executado dentro da VM Multipass:

```
multipass exec ca3-part1 -- bash /home/ubuntu/provision.sh
```

Descrição dos elementos do processo de provisioning:

```
multipass exec ca3-part1 -- bash /home/ubuntu/provision.: executa o script provision.sh dentro da VM, utilizando o interpretador Bash. Durante esta execução, são instaladas e configuradas automaticamente todas as dependências definidas no script, garantindo que o ambiente fica corretamente preparado.
```

Este processo permitiu automatizar a configuração do ambiente, assegurando consistência, reprodutibilidade e independência relativamente ao sistema anfitrião.


### 3.2 Clone do repositório e execução das aplicações dentro da VM

Após aceder à máquina virtual, o repositório do grupo foi clonado utilizando o Git.

![Clone](imagens/gitclone.png)

Desta forma, todos os ficheiros do projeto ficaram disponíveis localmente no ambiente da máquina virtual.

Dentro da VM, foi executada a aplicação Spring Boot com o seguinte comando:
```
./gradlew bootRun
```

![spring](imagens/springboot1.png)

O arranque bem-sucedido da aplicação confirmou que todas as dependências foram corretamente resolvidas e que o contexto do Spring foi inicializado sem erros.

A correta execução da aplicação Spring Boot dentro da máquina virtual foi também validada pelo comando curl, confirmando o correto funcionamento do endpoint REST.

![chat](imagens/gradleoutput.png)

O projeto Gradle basic demo foi igualmente executado dentro da máquina virtual.

A execução do projeto foi realizada com o comando:

```
./gradlew runServer
```

![chat](imagens/runServer.png)


A correta execução da aplicação confirmou que o ambiente Java e o Gradle estavam devidamente configurados na máquina virtual.

Ao tentar executar o cliente da aplicação de chat dentro da máquina virtual, através do comando:
```
./gradlew runClient
```
A execução falhou com a seguinte exceção:

![chat](imagens/runClient.png)

A falha na execução do cliente dentro da máquina virtual não está relacionada com erros de código ou de configuração do projeto, mas sim com as limitações do ambiente de execução da VM, que não suporta aplicações gráficas.

Por este motivo:

- o servidor da aplicação de chat foi corretamente executado dentro da máquina virtual;

- o cliente, por ser uma aplicação gráfica, deve ser executado no host, onde existe suporte para interface gráfica.

### 3.3 Comunicação com o host

Nesta secção é descrita a forma como foi estabelecida a comunicação entre a máquina host e as aplicações executadas no interior da máquina virtual, no contexto da solução alternativa baseada em Multipass.

Ao contrário do Vagrant, que facilita a configuração de Port Forwarding, permitindo mapear transparentemente portas da VM para o localhost do anfitrião, o Multipass não oferece este mecanismo de forma nativa na sua configuração padrão. Por este motivo, a comunicação não pode ser realizada via localhost. Em vez disso, o Multipass atribui um endereço IP único à instância, que deve ser utilizado explicitamente para estabelecer a ligação.

Esta diferença arquitetural obriga a que o acesso aos serviços (como a aplicação Spring Boot e a demonstração Gradle) seja feito diretamente através do IP da VM.

#### 3.3.1 Spring app

Para garantir que a aplicação Spring Boot aceita ligações externas, foi necessário configurar explicitamente o endereço e a porta de escuta do servidor. Esta configuração foi realizada no ficheiro `application.properties`.

```
server.address=0.0.0.0
server.port=8080
```

- A opção `server.address=0.0.0.0` instrui a aplicação a escutar em todas as interfaces de rede disponíveis, permitindo que pedidos provenientes do host sejam aceites. Sem esta configuração, o servidor estaria limitado ao endereço de loopback (localhost), impedindo o acesso externo à aplicação.

- A propriedade `server.port=8080` define a porta utilizada pela aplicação, garantindo consistência e facilitando o acesso a partir do browser ou de outras ferramentas no host.

Esta configuração foi essencial para permitir a comunicação entre o host e a aplicação Spring em execução na máquina virtual Multipass, viabilizando a interação com a interface web a partir do ambiente anfitrião.

![chat](imagens/runClient.png)

Após a configuração da aplicação, esta foi iniciada no interior da máquina virtual através do seguinte comando:

```
./gradlew bootRun
```

De seguida, a partir da máquina host, foi possível aceder à aplicação através de um browser, utilizando o seguinte endpoint:

```
http://192.168.1.91:8080/employees
```

O acesso bem-sucedido a este endereço confirma que a aplicação Spring se encontra corretamente em execução na máquina virtual Multipass e que a comunicação entre a VM e o host foi estabelecida com sucesso.
![springapp](imagens/outputhostmultipass.png)

#### 3.3.2 Gradle demo
Para além da aplicação Spring Boot, foi também testada a aplicação de demonstração em Gradle, correspondente a uma aplicação simples de chat cliente–servidor. Nesta aplicação, o servidor é executado no interior da máquina virtual, enquanto o cliente é executados na máquina host, permitindo validar a comunicação entre ambientes distintos.

O servidor foi iniciado no interior da máquina virtual através do Gradle Wrapper, utilizando o comando:
```
./gradlew runServer
```
![demo](imagens/runServerMultipassHost.png)

Para permitir a execução do cliente de chat a partir da máquina host, foi necessário realizar uma pequena alteração ao ficheiro `build.gradle` do projeto Gradle basic demo. Esta alteração teve como objetivo adaptar o cliente para estabelecer ligação ao servidor em execução na máquina virtual Multipass, utilizando o respetivo endereço IP e porta.

Foi criada uma nova task Gradle, denominada `runClientMultipass`, conforme apresentado de seguida:

![demo](imagens/runClientMultipass.png)


Esta task permite lançar o cliente de chat especificando explicitamente o endereço IP da máquina virtual Multipass (192.168.1.91) e a porta do servidor (59001). Desta forma, o cliente executado no host consegue comunicar corretamente com o servidor em execução no interior da VM.

Após esta configuração, o cliente pôde ser executado a partir do host através do comando:
```
./gradlew runClientMultipass
```


![demo](imagens/runClientMultipassHost.png)

![demo](imagens/chatHostMultipass.png)


A execução bem-sucedida do cliente confirmou a correta comunicação entre o host e a máquina virtual Multipass.

### 3.4 Automatização do cloning, building e arranque das aplicações

#### 3.4.1 Setup.ps1

Tendo em vista a ausência de um ficheiro equivalente ao Vagrantfile para Multipass, foi criado o ficheiro `setup.ps1`, o qual corresponde a um script que permite automatizar as tarefas necessárias. 

Neste ficheiro, foi configurado o lançamento da VM, a transferência do ficheiro de provisionamento para esta, bem como a injeção de variáveis de ambiente e, finalmente, a execução do `provision.sh` dentro da VM. 

**Variáveis de ambiente**

  Ao contrário do que ocorre com o Vagrant, que possui um mecanismo integrado que lhe permite o acesso a variáveis de ambiente da máquina anfitriã, as VMs criadas com Multipass não têm a capacidade de aceder diretamente a essas variáveis. 

  Para permitir a injeção das variáveis de ambiente declaradas no host, estas tiveram de ser incluídas no ficheiro `setup.ps1`, tal como surge na imagem. Desta forma, as variáveis necessárias, são passadas para a VM imediatamente antes da execução do script de provisionamento.

  ![setup_clone](imagens/mp1_setup_3.png)

#### 3.4.2 Provision.sh

No ficheiro provision.sh, para além das dependências já incluídas, foram adicionadas as funcionalidades correspondentes à clonagem do repositório a partir das variáveis injetadas pelo `setup.ps1`, à build da aplicação spring e à sua execução, bem como à configuração da persisntência da pasta destinada à base de dados H2.

A configuração deste ficheiro seguiu a lógica utilizada para Vagrant e, como tal, foi desenvolvida de forma semelhante, tendo em atenção as situações em que o funcionamento do Multipass exige uma abordagem diferente.

![permissoes](imagens/permissoes_multipass.png)
Este comando redefine recursivamente o proprietário e o grupo de todos os ficheiros do diretório pessoal para o utilizador atual, assegurando as permissões corretas após o provisionamento automático da instância Multipass.

No sentido de evitar repetição das descrições já apresentadas para Vagrant, seguem abaixo apenas as figuras representativas do código implementado no script de provisionamento:

* Clonagem do repositório

  ![variaveis_prov_clone](imagens/mp_variaveis_clone.png)

  ![cloning](imagens/clone_repo_mp.png)

* Spring build

  ![spring_build](imagens/spring_build_mp.png)

* Spring run

  ![spring_run](imagens/spring_run_mp.png)

* Gradle demo build

  ![gradle_build](imagens/buildgradle.png)

* Run Gradle demo

  ![gradle_build](imagens/rungradle.png)

### 3.5 Persistência da base de dados H2

A persistência da base de dados foi assegurada através da criação de uma pasta no sistema host e posteriormente montada na máquina virtual usando o mecanismo de mounts do Multipass.

No ficheiro `setup.ps1`:

![create_mount_host](imagens/criar_mount_h2.png)

Descrição dos elementos:
```
- $DB_HOST_PATH = "$PWD\db-data": Define a variável que guarda o caminho para a pasta onde os dados serão armazenados no host.

- $PWD: garante que o caminho é relativo à pasta onde o script está a ser executado.

- Test-Path $DB_HOST_PATH: Verifica se a pasta já existe no host, evitando recriá-la desnecessariamente.

- if (!(Test-Path $DB_HOST_PATH)) { ... }: Condição que cria a pasta apenas se esta não existir.

- New-Item -ItemType Directory -Path $DB_HOST_PATH: Comando da PowerShell responsável pela criação a pasta de armazenamento persistente no host
```

![mount_host](imagens/montagem_multipass.png)

Descrição dos elementos:
```
- multipass mount: Monta a pasta do host dentro da máquina virtual.

- $DB_HOST_PATH: Caminho da pasta no host que será montada.

- ca3-part1:/data: O diretório /data passa a ser o ponto de armazenamento persistente dentro da VM.
```


No ficheiro `provision.sh`:

![mount_h2](imagens/persistencia_h2_mp.png)

Descrição dos elementos:
```
- $DB_PATH: Variável que indica o caminho da pasta montada na VM, definida aquando da execução do script.

- mkdir -p "$DB_PATH/h2db": Cria a subpasta h2db dentro da pasta montada, garantindo que a estrutura necessária existe.

- chmod ugo+rwx "$DB_PATH/h2db": Concede permissões de leitura, escrita e execução a todos os utilizadores, para que o processo H2 possa manipular ficheiros.
```

# 4. Parte 2

## 4.1 Configuração do setup.ps1

Foram criadas duas VMs, uma destinada a executar a aplicação e a outra com a responsabilidade de executar a base de dados em modo de servidor. 

As configurações mais gerais das VMs constam no ficheiro `setup.ps1`, enquanto que os detalhes das responsabilidades atribuídas a cada máquina foram colocados nos scripts de provisionamento (`app-provision.sh` e `db-provision.sh`).

Visão geral do `setup.ps1` nesta fase:

![setup_mp2](imagens/mp2_setup.png) 

### 4.1.1 Alocação de recursos

No sentido de configurar a alocação adequada de recursos a cada uma das máquinas, foi utilizado o script `setup.ps1`.

Como estas definições apenas podem ser implementadas aquando do primeiro arranque das VMs, os recursos foram incluídos no comando responsável pelo lançamento de cada uma. 

* multipass-db - Mantivemos os recursos padrão já atribuídos pelo Multipass quando uma VM é criada.
* multipass-app - Incluímos 2 GB de memória, para permitir uma performance mais suave (com apenas 1 GB é possível sentir o quão pesados o build e a execução da aplicação se tornam).

![alocação_recursos](imagens/mp2_setup_recursos.png)

### 4.2 Máquina Virtual da Base de Dados

A configuração da VM responsável pela base de dados (multipass-db) foi introduzida no ficheiro `db-provision.sh`.

#### 4.2.1 Base de dados em Server Mode

A VM da base de dados foi configurada para executar o H2 Database em modo servidor (em background), permitindo conexão remota de outras máquinas

Foram utilizados dois portos diferentes:
* 9092: Conexões TCP da base de dados
* 8082: Interface web de administração da consola do H2

![app-provision](imagens/run_h2_mp2.png)

Este script permite verificar e enviar uma mensagem de confirmação relativamente à execução do processo, incluindo o seu PID.


### 4.3 Máquina Virtual da Aplicação

A configuração da VM responsável pela execução da aplicação (multipass-app) foi introduzida no ficheiro `app-provision.sh`.

#### 4.3.1 Edição do ficheiro application.properties

De forma a comportar a execução da base de dados como servidor na VM multipass-db foi também automatizada, criámos um pequeno script dentro do `app-provision.sh`.

Este script automatiza a criação do ficheiro `application.properties` durante o provisionamento, configurando a ligação à base de dados H2 através do endereço IP da base de dados fornecido como argumento pelo `setup.ps1`. 

![app_prop](imagens/app_properties_mp2.png)

#### 4.3.2 Startup Check

Para a inclusão do startup check, foi desenvolvido um ciclo que permite que a aplicação só seja executada dada uma determinada condição, neste caso a acessibilidade da base de dados.

Mais uma vez, o código implementado é idêntico ao utilizado no Vagrant: 
* Utilizámos netcat para verificar se o porto 9092 está acessível no host multipass-db
* A verificação repete-se a cada 2 segundos até se confirmar que o porto está acessível
* Timeout de 60 segundos
* Se a base de dados não estiver disponível após o timeout, o script termina com uma mensagem erro

![startupcheck_mp](imagens/spring_run_check_mp2.png)


### 4.4 Configuração e Acesso SSH

A autenticação SSH é gerida segundo o paradigma de Infrastructure as Code, eliminando configurações manuais pós-arranque. O script setup.ps1 gera localmente um par de chaves RSA de 2048-bits e recorre ao protocolo Cloud-Init para injetar a chave pública diretamente na configuração de inicialização das instâncias. Desta forma, as máquinas multipass-app e multipass-db ficam acessíveis de forma segura imediatamente após o boot.

#### 4.4.1 Script setup
O script setup.ps1 garante que a chave é injetada no momento exato em que a máquina é criada.A lógica de execução divide-se em:

**1. Definição de Caminhos e Portabilidade**

  A primeira etapa do script (setup.ps1) foca-se na definição de variáveis de ambiente para garantir que a automação é robusta e portável.

  ![SSH](imagens/keypathsSSH.png)

  Descrição dos elementos:

  ```
  $PSScriptRoot: Em vez de utilizarmos caminhos fixos (ex: C:\Users\Ines\...) que quebrariam o script noutros computadores, utilizamos a variável automática $PSScriptRoot. Isto garante que o script sabe sempre o caminho absoluto da pasta onde se encontra, independentemente de onde o projeto for descarregado.

  $KeyPath: Constrói o caminho completo para a chave SSH, assegurando que o par de chaves é gerado e lido exatamente na raiz do projeto.

  $CloudInitPath: Define onde o ficheiro temporário de configuração da cloud será criado antes de ser injetado nas VMs.
  ```

**2. Geração Condicional de Chaves SSH (Idempotência)**

  O script implementa uma verificação lógica para garantir que a execução é segura e repetível sem intervenção manual.

    ![SSH](imagens/geracaoSSH.png)


  Descrição dos elementos:

  ```
  Verificação (Test-Path): Antes de agir, o script verifica se o ficheiro da chave já existe. Isto evita que chaves antigas (e configuradas nas VMs) sejam acidentalmente sobrepostas se correr o script uma segunda vez.

  Algoritmo Standard: Utiliza-se o algoritmo RSA com 2048 bits (-t rsa -b 2048), que é o padrão de compatibilidade e segurança para este tipo de ambiente.

  (-N '""'): Define uma passphrase vazia. Sem isto, o comando ssh-keygen seria interativo e pausaria a execução do script à espera que o utilizador digitasse uma password.
  ```

**3. Leitura da Chave Pública**

  Uma vez garantida a existência do par de chaves, o script precisa de obter o conteúdo da chave pública para a poder injetar na configuração das máquinas.

  ![SSH](imagens/SSHcontent.png)

  Descrição dos elementos:

  ```
  Acesso ao Ficheiro .pub: O script lê o ficheiro que tem a extensão .pub (a chave pública), que é a única parte do par que pode e deve ser partilhada com o servidor.

  Parâmetro -Raw: Esta flag é essencial. Por defeito, o comando Get-Content do PowerShell lê um ficheiro como um array (lista) de linhas. Ao usar -Raw, forçamos a leitura do ficheiro inteiro como uma única String. Isto é crucial para garantir que a chave é formatada corretamente quando for inserida no ficheiro YAML no passo seguinte, evitando erros de sintaxe no Cloud-Init.
  ```

**4. Construção Dinâmica da Configuração Cloud-Init**

  Com a chave pública lida para a memória, o script constrói o conteúdo do ficheiro de configuração necessário para o aprovisionamento da máquina.

  ![SSH](imagens/cloudinitSSH.png)

  Descrição dos elementos:
  ```
  Estrutura YAML: O script define uma variável $CloudInitContent utilizando uma Here-String (@" ... "@) do PowerShell. Isto permite criar um bloco de texto multilinhas formatado como YAML, que é a linguagem que o Cloud-Init compreende.

  Injeção de Variável: O ponto crucial deste passo é a linha - $PublicKeyContent. Aqui, o PowerShell substitui automaticamente a variável pelo conteúdo real da chave pública definida anteriormente.

  Configuração de Utilizador: A diretiva users instrui o Cloud-Init a configurar o utilizador ubuntu e a adicionar a nossa chave à lista de chaves autorizadas (ssh_authorized_keys).
  ```


**5. Criação do Ficheiro de Configuração (Persistência)**

  Por fim, o conteúdo gerado em memória é gravado num ficheiro físico no disco, pronto a ser consumido pelo Multipass.

  ![SSH](imagens/yamlfileSSH.png)

  Descrição dos elementos:
  ```
  Out-File: escreve a string YAML criada anteriormente no caminho definido em $CloudInitPath.

  -Encoding ASCII: Por defeito, o PowerShell pode criar ficheiros em UTF-16, um formato que o interpretador de Cloud-Init dentro do Linux muitas vezes não consegue ler corretamente, causando falha no arranque. Ao forçar a codificação ASCII, garantimos compatibilidade total com o sistema operativo da máquina virtual (Ubuntu).
  ```

**6. Injeção de Configuração no Arranque (Provisionamento)**
  
  O elemento crucial no comando de lançamento das máquinas é o argumento --cloud-init.

  ![SSH](imagens/launchSSH.png)

  Descrição dos elementos:
  ```
  Aplicação da Configuração: Este parâmetro instrui o Multipass a ler o ficheiro YAML gerado anteriormente (cloud-init.yaml) e a aplicar as suas instruções durante o primeiro processo de boot da máquina.

  Autorização SSH: É através deste mecanismo que a chave pública (que estava no ficheiro YAML) é efetivamente transferida para dentro da VM e adicionada à lista de chaves autorizadas (authorized_keys). 
  ```

#### 4.4.2 Acesso por SSH

Após o provisionamento automático, as instâncias multipass-app e multipass-db encontram-se configuradas para aceitar conexões seguras. O acesso remoto é realizado estritamente via Public Key Authentication, utilizando o par de chaves RSA gerado durante a fase de setup.~

Dado que as máquinas virtuais são iniciadas em modo Bridged (ligação direta à rede Wi-Fi do anfitrião), os endereços IP são atribuídos dinamicamente pelo servidor DHCP da rede local.

Para identificar os endereços IPv4 atribuídos a cada instância, deve-se consultar a tabela de execução do Multipass:

```
multipass list
```

![SSH](imagens/list_ssh.png)

A ligação SSH é efetuada utilizando o cliente OpenSSH nativo, referenciando explicitamente a chave privada local para a autenticação. O utilizador por defeito nas instâncias Multipass é ubuntu.

O comando segue a seguinte sintaxe padrão:
```
ssh -i .\id_multipass_key ubuntu@<IP_DA_MAQUINA>
```

![SSH](imagens/SSH_APP.png)

![SSH](imagens/SSH_DB.png)



# Autoavaliação
Consideramos que ambos os membros da equipa contribuiram de forma semelhante e equilibrada para o presente projeto. Assim sendo, a autoavaliação para cada membro corresponde a 50%, refletindo a divisão justa do trabalho e o igual empenho ao longo do seu decurso