# CA3

## Índice
[Parte1](#parte-1)

# Vagrant

## Introdução ao Vagrant 

O Vagrant é uma ferramenta amplamente utilizada na área de DevOps para a criação e gestão de ambientes de desenvolvimento virtualizados de forma simples, reprodutível e automatizada. Através do uso de máquinas virtuais e de ficheiros de configuração declarativos, o Vagrant permite garantir que todos os membros de uma equipa trabalham em ambientes consistentes, reduzindo problemas relacionados com diferenças de configuração entre sistemas.

Neste trabalho, o Vagrant é utilizado para automatizar a criação de um ambiente de desenvolvimento baseado em Linux, recorrendo a uma máquina virtual Ubuntu. O ambiente é configurado através de um Vagrantfile, onde são definidas as características da máquina virtual, o encaminhamento de portas, as pastas sincronizadas e o processo de provisionamento.

O provisionamento é realizado através de um script shell, responsável pela instalação das dependências necessárias, clonagem do repositório do projeto, compilação e execução das aplicações, bem como pela configuração de mecanismos de persistência de dados. A utilização de variáveis de ambiente permite controlar dinamicamente o comportamento do provisionamento, tornando o processo flexível e adaptável a diferentes cenários de execução.

Desta forma, o Vagrant assume um papel central na automatização do ambiente de desenvolvimento, contribuindo para a reprodutibilidade, escalabilidade e eficiência do processo de desenvolvimento e validação das aplicações.

## Conceitos fundamentais do Vagrant

Para uma utilização eficaz do Vagrant, é importante compreender alguns conceitos fundamentais que estão na base do seu funcionamento e que influenciam diretamente a forma como os ambientes virtuais são criados e geridos.

### Vagrantfile

O Vagrantfile é o ficheiro central de configuração do Vagrant. Escrito em Ruby, define de forma declarativa todas as características do ambiente virtual, incluindo:

- A box utilizada como base da máquina virtual;

- As configurações de rede e encaminhamento de portas;

- As pastas sincronizadas entre o host e a máquina virtual;

- O tipo de provider utilizado (por exemplo, VirtualBox);

- Os mecanismos de provisionamento.

Este ficheiro permite garantir que o ambiente pode ser recriado de forma consistente em qualquer máquina.

### Boxes

As boxes são imagens base de máquinas virtuais utilizadas pelo Vagrant. Contêm um sistema operativo pré-configurado e servem como ponto de partida para a criação da VM. A utilização de boxes padronizadas, como a bento/ubuntu-22.04, permite acelerar a criação de ambientes e assegurar compatibilidade entre diferentes sistemas.

### Providers

Os providers são os responsáveis por executar a máquina virtual. O Vagrant suporta vários providers, sendo o VirtualBox um dos mais utilizados. O provider define aspetos como a alocação de recursos (memória, CPU) e a forma como a VM é gerida no sistema anfitrião.

### Provisionamento

O provisionamento corresponde ao processo de configuração automática da máquina virtual após o seu arranque. Pode ser realizado através de scripts shell ou ferramentas de configuração mais avançadas, como Ansible ou Puppet.
Neste trabalho, o provisionamento é utilizado para:

- Instalar dependências;

- Configurar serviços;

- Clonar repositórios;

- Compilar e executar aplicações.

### Variáveis de ambiente

O Vagrant permite a passagem de variáveis de ambiente do sistema anfitrião para a máquina virtual. Este mecanismo é particularmente útil para controlar o comportamento do provisionamento sem necessidade de alterar o código, tornando o processo mais flexível e reutilizável.

### Pastas sincronizadas

As pastas sincronizadas permitem a partilha de ficheiros entre o host e a máquina virtual. São frequentemente utilizadas para:

- Partilhar código-fonte;

- Garantir persistência de dados;

Neste projeto, esta funcionalidade foi essencial para assegurar a persistência da base de dados H2.

### Rede e encaminhamento de portas

O Vagrant permite configurar redes virtuais e encaminhamento de portas, possibilitando o acesso a serviços que estão a correr dentro da VM a partir do sistema anfitrião. Esta funcionalidade é essencial para testar aplicações web e serviços distribuídos em ambiente local.


## Parte 1

### Criação da máquina virtual utilizando Vagrant

A partir da linha de comandos da PowerShell, foi criado um diretório vazio (`mkdir vagrant_part1`) e, nesse mesmo diretório foi utilizado o comando `vagrant init`. Este comando permitiu a criação do ficheiro Vagrantfile.

![vagrant_init_output](imagens/vagrant_init_output.png)

Para automatizar a instalação de dependências dos projetos, criamos o seguinte script, o qual foi adicionado como "path" na secção de provisioning do Vagrantfile.

![shell_script](imagens/shell_script1.png)

*INSERIR IMAGEM DO VAGRANT FILE COM O PATH*

De seguida, utilizou-se `vagrant up` para arrancar a máquina virtual. Como esta foi a primeira vez que a máquina arrancou, a secção de provisioning foi automaticamente executada, não sendo necessário especificar este passo no comando utilizado.

Fez-se login com o comando `vagrant ssh` e, para verificar a correta instalação das dependências, utilizou-se:

```
gradle --version && java -version && mvn -version && apache2 -v && git --version
```

### Clonagem do repositório dentro da máquina virtual

Para clonar o repositório, utilizou-se:

```
git clone https://github.com/devops2526-1252002-12519977/devops2526-1252002-1251997.git
```

### Interaction with applications

### CA2 - part1

verificar se de facto é necessário colocar ip estático


fiz port forwarding 59001 para 59001, corri o server na vm e o client no host

quando corremos o server na vm e o client no host, tudo ok
quando corremos o server no host e o client na vm, não funciona porque a vm não possui um graphical user interface (GUI)

temos de criar variável de ambiente para host do ip para correr em todas as maquinas??

### CA2 - part2
fiz port forwarding 8080 para 8080, corri o bootRun na vm e abri o http://localhost:8080/employees no host

### X. Automatização do cloning, building e arranque das aplicações

De forma a automatizar o processo de configuração das aplicações dentro da máquina virtual, foi utilizado um script de provisionamento em shell em conjunto com variáveis de ambiente.
Esta abordagem permite controlar de forma flexível quais os passos que devem ser executados durante o provisionamento, evitando a repetição desnecessária de operações como a clonagem do repositório ou a recompilação das aplicações.

#### X.1 Vagrantfile

No ficheiro Vagrantfile, foram decladaradas as variáveis de ambiente.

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

#### X.2 Provision.sh

O script provision.sh contém a lógica de automatização da clonagem, compilação e arranque das aplicações.

#### X.2.1 Declaração dos Paths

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


#### X.2.2 Estado das variaveis de ambiente

No início do script de provisionamento, é apresentada no terminal a listagem do estado das variáveis de ambiente recebidas pelo provision.sh. Esta informação tem como objetivo facilitar a validação do comportamento do provisionamento e apoiar a fase de debug.

![Clonagem](imagens/variaveisVagrant.png)

#### X.2.3 Clonagem do repositório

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


#### X.2.3 Spring build

A compilação da aplicação Spring Boot é controlada pela variável de ambiente BUILD_SPRING.

![Spring](imagens/springbuild.png)

Quando BUILD_SPRING=true, o script acede ao diretório da aplicação Spring Boot e executa o comando ./gradlew build, responsável pela compilação do projeto.

Quando BUILD_SPRING=false, a fase de compilação é ignorada, evitando recompilações desnecessárias.

Para ativar a compilação da aplicação Spring Boot, devem ser executados os seguintes comandos na pasta onde se encontra o Vagrantfile:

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


#### X.2.3 Spring run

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

A comunicação entre o host e a máquina virtual é realizada através de port forwarding, configurado no Vagrantfile, que encaminha a porta 8080 da VM para a porta 8080 do host.

No caso específico desta aplicação, é possível validar o funcionamento acedendo diretamente a um endpoint REST, por exemplo:
```
http://localhost:8080/employees
```
![Spring](imagens/http.png)


Durante o processo:

- O script de provisionamento recebeu corretamente o estado das variáveis de ambiente, com RUN_SPRING=true;

- A aplicação Spring Boot foi iniciada com sucesso utilizando os artefactos já compilados;

- As restantes etapas do provisionamento foram corretamente ignoradas;


#### X.2.3 Gradle demo build

A compilação da aplicação de demonstração baseada em Gradle é controlada pela variável de ambiente BUILD_GRADLE.

No script de provisionamento, esta etapa é executada apenas quando a variável está definida como true.

![Gradle](imagens/buildgradle.png)

Para ativar a compilação da aplicação Gradle, devem ser executados os seguintes comandos na pasta onde se encontra o Vagrantfile:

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


#### X.2.4 Run Gradle demo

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

### Y Persistência da base de dados H2

Tem como o objetivo de garantir que a base de dados H2 mantém os dados mesmo após reinícios da máquina virtual, utilizando armazenamento em disco num diretório sincronizado entre o host e a VM.

Por defeito, a H2 é frequentemente usada em modo in-memory, o que faz com que todos os dados sejam perdidos quando a aplicação é reiniciada. 

#### Y.1 Pasta sincronizada para persistência

No Vagrantfile, foi definida uma pasta sincronizada entre o host e a máquina virtual, destinada ao armazenamento persistente da base de dados H2:

![Database](imagens/vfdatabase.png)

```
- ./h2data → diretório no sistema anfitrião (host)

- /vagrant_data/h2db → diretório dentro da máquina virtual
```

Esta configuração garante que os ficheiros da base de dados H2 são armazenados no host e os dados não são perdidos quando a VM é desligada ou reiniciada.

#### Y.2 Preparação da pasta no provisionamento

No script provision.sh, é garantida a existência e permissões corretas da pasta destinada à base de dados:

![Database](imagens/database.png)

Esta etapa assegura que:

- A pasta de armazenamento existe

- A aplicação Spring Boot tem permissões para criar e escrever ficheiros da base de dados

#### Y.3 Configuração da H2 para armazenamento em disco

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

## Parte 2

# Multipass

## Parte 1

### Z.1 Criação e configuração da VM com Multipass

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

Para automatizar a instalação das dependências necessárias à execução da aplicação no ambiente virtual, foi criado um script de provisioning denominado provision.sh. Este script foi desenvolvido no host e é responsável por preparar o ambiente da máquina virtual de forma consistente e reprodutível.

No contexto do Multipass, a imagem Ubuntu utilizada é mínima e não inclui, por defeito, o Java Development Kit (JDK). No entanto, a execução da aplicação depende do Gradle Wrapper (gradlew), o qual requer uma instalação funcional do JDK. Por esse motivo, é necessária a instalação explícita do OpenJDK 17 durante o processo de provisioning.

O script começa por atualizar a lista de pacotes disponíveis e verifica se o Java e o Git se encontram instalados. Caso contrário, procede à sua instalação automática. De seguida, são configuradas as variáveis de ambiente JAVA_HOME e PATH, garantindo que a JVM correta é utilizada durante a execução da aplicação. Por fim, são executados comandos de verificação para confirmar que as dependências foram corretamente instaladas.

Em contraste, no Vagrant, esta instalação não foi necessária, uma vez que a base box selecionada já incluía o JDK previamente instalado. Assim, enquanto o Multipass exige uma configuração inicial mais explícita, o Vagrant simplifica o provisioning ao disponibilizar ambientes mais completos, reduzindo o número de passos necessários.

Este processo de provisioning assegura que a máquina virtual fica corretamente preparada para a compilação e execução da aplicação, independentemente do sistema anfitrião.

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


### Z.2 Clone do repositório e execução das aplicações dentro da VM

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

### Z.3 Comunicação com o host

Nesta secção é descrita a forma como foi estabelecida a comunicação entre a máquina host e as aplicações executadas no interior da máquina virtual, no contexto da solução alternativa baseada em Multipass. Devido às características da configuração de rede utilizada, foi necessário realizar alguns ajustes adicionais para permitir o acesso externo às aplicações, garantindo que os serviços em execução na VM pudessem ser corretamente utilizados a partir do host. São apresentados, de seguida, os procedimentos adotados para viabilizar a comunicação com a aplicação Spring Boot e com a aplicação de demonstração em Gradle.

#### Z.3.1 Spring app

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

#### Z.3.2 Gradle demo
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
