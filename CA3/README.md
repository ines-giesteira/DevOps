# CA3

## Índice
[Parte1](#parte-1)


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
- config.vm.provision "shell" - Este elemento define o tipo de provisionador utilizado pelo Vagrant. Neste caso, é utilizado um provisionador do tipo shell, o que significa que o Vagrant irá executar um script Bash durante o processo de criação ou reprovisionamento da máquina virtual

- do |s| ... end - Este bloco permite configurar os parâmetros do provisionador. A variável s representa o objeto de configuração do provisionamento e é utilizada para definir o caminho do script e as variáveis de ambiente associadas.

- s.env = { ... } - Este bloco define um conjunto de variáveis de ambiente que são passadas para o script provision.sh. Estas variáveis permitem controlar dinamicamente quais os passos do provisionamento que devem ser executados.

- CLONE_REPO – controla se o repositório é clonado para dentro da VM

- BUILD_SPRING – controla se a aplicação Spring Boot é compilada

- RUN_SPRING – controla se a aplicação Spring Boot é iniciada

- BUILD_GRADLE – controla se a aplicação de demonstração em Gradle é compilada

- RUN_GRADLE – controla se a aplicação Gradle é executada

- "CLONE_REPO" => ENV["CLONE_REPO"] || "false" -  Se a variável CLONE_REPO estiver definida no sistema anfitrião (host), o seu valor é passado para a máquina virtual. Caso contrário, o valor por defeito é "false". Esta variável controla se o repositório do projeto deve ou não ser clonado durante o provisionamento.

- s.path = "provision.sh" - Indica o caminho para o script de provisionamento que será executado pelo Vagrant. O ficheiro provision.sh contém toda a lógica responsável por instalação de dependências, clonagem do repositório, compilação das aplicações e arranque dos serviços
```

#### X.2 Provision.sh

O script provision.sh contém a lógica de automatização da clonagem, compilação e arranque das aplicações.

#### X.2.1 Declaração dos Paths

No início do script provision.sh foram definidas variáveis responsáveis por centralizar os caminhos do repositório remoto, do repositório local e das aplicações a configurar.
Esta abordagem melhora a legibilidade do script, facilita a manutenção e evita a repetição de caminhos ao longo do processo de provisionamento.

As seguintes variáveis foram declaradas:
```
- REMOTE_REP – contém o URL do repositório remoto do grupo no GitHub.
Esta variável é utilizada durante o processo de clonagem do projeto para a máquina virtual.

- LOCAL_REP – define o diretório local, dentro da máquina virtual, onde o repositório será clonado. 

- SPRING_PATH – indica o caminho para a aplicação Building REST services with Spring, desenvolvida na unidade curricular anterior. Este caminho é utilizado para executar as operações de compilação e arranque da aplicação Spring Boot.

- CHAT_PATH – define o caminho para a aplicação de demonstração baseada em Gradle (Gradle basic demo). Esta variável é utilizada para executar o build e a execução da aplicação de chat.
```
![Vagrant](imagens/caminhos.png)

#### X.2.2 Estado das variaveis de ambiente

No início do script de provisionamento, é apresentada no terminal a listagem do estado das variáveis de ambiente recebidas pelo provision.sh. Esta informação tem como objetivo facilitar a validação do comportamento do provisionamento e apoiar a fase de debug.

![Clonagem](imagens/estadoVariaveis.png)

#### X.2.3 Clonagem do repositório

A clonagem do repositório é controlada pela variável de ambiente CLONE_REPO.
Este mecanismo permite evitar clonagens repetidas sempre que o provisionamento é executado.

![Vagrant](imagens/clonagemrep.png)

Descrição dos elementos:
```
if [ "$CLONE_REPO" = "true" ] – condição que verifica se a clonagem foi explicitamente ativada pelo utilizador.

[ -d "$LOCAL_REP/.git" ] – verifica se o repositório já existe localmente, testando a presença do diretório .git.

git clone "$REMOTE_REP" "$LOCAL_REP" – clona o repositório remoto definido em REMOTE_REP para o diretório local definido em LOCAL_REP.
```

No PowerShell, a clonagem é ativada executando os seguintes comando na pasta onde se encontra o Vagrantfile:

```
$env:CLONE_REPO="true" - define a variável de ambiente que indica ao script de provisionamento que o repositório deve ser clonado.

vagrant provision -  executa novamente o provisionamento da máquina virtual existente, aplicando apenas as ações ativadas pelas variáveis de ambiente.
```

Caso a variável não seja definida, ou seja definida como "false", o passo de clonagem é ignorado.

Output obtido:

![Clonagem](imagens/cloneVariavel.png)

O script provision.sh recebeu corretamente as variáveis de ambiente definidas no host, com CLONE_REPO=true e as restantes variáveis desativadas;

![Clonagem](imagens/outputClone.png)

O repositório não foi clonado novamente, uma vez que já existia localmente;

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

![Spring](imagens/outputspring1.png)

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

![Spring](imagens/runspringoutput1.png)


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

![Gradle](imagens/outputgradle1.png)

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

![Gradle](imagens/outputrungradle.png)

![Gradle](imagens/outputrungradle1.png)

A aplicação Gradle demo utiliza uma arquitetura cliente–servidor.

O servidor é executado dentro da máquina virtual através da task runServer, ficando à escuta na porta 59001.

O cliente é executado no sistema anfitrião através da task runClient, ligando-se ao servidor através da porta encaminhada pelo Vagrant.

# (COLOCAR IMAGENS DO CHAT)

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
