# CA4 - Docker

# Índice 
- [CA4 - Docker](#ca4---docker)
- [Introdução ao Docker](#introdução-ao-docker)
  - [Porquê usar Docker](#porquê-usar-docker)
  - [Arquitetura do Docker](#arquitetura-do-docker)
  - [Imagens Docker](#imagens-docker)
  - [Contentores Docker](#contentores-docker)
  - [Dockerfile: construção de imagens](#dockerfile-construção-de-imagens)
  - [Construir e etiquetar imagens](#construir-e-etiquetar-imagens)
  - [Executar e gerir contentores](#executar-e-gerir-contentores)
  - [Volumes e bind mounts para dados](#volumes-e-bind-mounts-para-dados)
  - [Fundamentos de rede no Docker](#fundamentos-de-rede-no-docker)
  - [Docker Hub e registos](#docker-hub-e-registos)
  - [Comandos Docker essenciais](#comandos-docker-essenciais)
- [Parte 1](#parte-1)
  - [1. Estratégias de build](#1-estratégias-de-build)
    - [1.1 -  Versão 1 (Chat Server)](#11---versão-1-chat-server)
      - [1.1.1 - Dockerfile (Chat app V1)](#111---dockerfile-chat-app-v1)
      - [1.1.2 - Docker build](#112---docker-build)
      - [1.1.3 - Docker run](#113---docker-run)
    - [1.2 - Versão 1 (Spring app)](#12---versão-1-spring-app)
      - [1.2.1 - Dockerfile (Spring app)](#121---dockerfile-spring-app)
      - [1.2.2 - Docker build](#122---docker-build)
      - [1.2.3 - Docker run](#123---docker-run)
    - [1.3 - Versão 2 (Chat app)](#13---versão-2-chat-app)
      - [1.3.1 - Dockerfile (Chat app V2)](#131---dockerfile-chat-app-v2)
      - [1.3.2 - Docker build & Docker run](#132---docker-build--docker-run)
    - [1.4 - Versão 2 (Spring app)](#14---versão-2-spring-app)
      - [1.4.1 - Dockerfile (Spring app V2)](#141---dockerfile-spring-app-v2)
      - [1.4.2 - Docker build & Docker Run](#142---docker-build--docker-run)
  - [2 - Docker history](#2---docker-history)
    - [2.1 - Análise da Versão 1 (Chat Server )](#21---análise-da-versão-1-chat-server-)
    - [2.2 - Análise da versão 2 (Spring app)](#22---análise-da-versão-2-spring-app)
  - [3 - Versão 3: Multi-Stage](#3---versão-3-multi-stage)
    - [3.1 - Chat Server](#31---chat-server)
      - [3.1.1 - STAGE 1: Ambiente de Construção (builder)](#311---stage-1-ambiente-de-construção-builder)
      - [3.1.2 - STAGE 2: Ambiente de Execução (Runtime)](#312---stage-2-ambiente-de-execução-runtime)
      - [3.1.3 - Docker build & Docker run](#313---docker-build--docker-run)
    - [3.2 - Docker file (Spring app)](#32---docker-file-spring-app)
      - [3.2.1 - STAGE 1: O Ambiente de Construção (builder)](#321---stage-1-o-ambiente-de-construção-builder)
      - [3.2.2 - STAGE 2: O Ambiente de Execução (Runtime)](#322---stage-2-o-ambiente-de-execução-runtime)
    - [3.3 - Docker build & Docker run](#33---docker-build--docker-run)
  - [4 - Monitorização de Recursos em Tempo Real](#4---monitorização-de-recursos-em-tempo-real)
  - [5 - Docker Hub](#5---docker-hub)
    - [5.1 - Autenticação e Preparação das Imagens](#51---autenticação-e-preparação-das-imagens)
    - [5.2 - Envio das Imagens (Push)](#52---envio-das-imagens-push)
- [Parte 2](#parte-2)
  - [1. Docker-compose (Criação dos containers web e db)](#1-docker-compose-criação-dos-containers-web-e-db)
  - [2. Conectividade de Rede e Orquestração de Serviços](#2-conectividade-de-rede-e-orquestração-de-serviços)
    - [2.1. Resolução de Nomes e Conectividade](#21-resolução-de-nomes-e-conectividade)
    - [2.2. Health Check e Ordem de Arranque](#22-health-check-e-ordem-de-arranque)
  - [3. Configuração do volume para persistência dos dados H2](#3-configuração-do-volume-para-persistência-dos-dados-h2)
  - [4. Configuração com Variáveis de Ambiente](#4-configuração-com-variáveis-de-ambiente)
    - [4.1. Ficheiro .env](#41-ficheiro-env)
    - [4.2. Injeção no Docker Compose](#42-injeção-no-docker-compose)
  - [5. Docker Hub](#5-docker-hub-1)
- [Solução Alternativa](#solução-alternativa)
- [Podman](#podman)
  - [Introdução ao Podman](#introdução-ao-podman)
  - [Arquitetura Daemonless](#arquitetura-daemonless)
    - [Modelo Docker (Cliente–Servidor)](#modelo-docker-cliente–servidor)
    - [Modelo Podman (Fork/Exec)](#modelo-podman-forkexec)
  - [Execução Rootless (Segurança)](#execução-rootless-segurança)
  - [Compatibilidade OCI e “Drop-in Replacement”](#compatibilidade-oci-e-drop-in-replacement)
  - [Composição de Imagens e Camadas (OCI)](#composição-de-imagens-e-camadas-oci)
  - [Eficiência e Multi-Stage Builds](#eficiência-e-multi-stage-builds)
  - [Monitorização de Recursos (cgroups e Kernel)](#monitorização-de-recursos-cgroups-e-kernel)
  - [Interoperabilidade OCI e Integração com Docker Hub](#interoperabilidade-oci-e-integração-com-docker-hub)
- [Parte 1 (Solução Alternativa)](#parte-1-solução-alternativa)
  - [1. Configuração do Ambiente](#1-configuração-do-ambiente)
  - [2. Implementação e Construção de Imagens](#2-implementação-e-construção-de-imagens)
    - [2.1. Versão 1: Chat Server (Build In-Container)](#21-versão-1-chat-server-build-in-container)
    - [2.2. Versão 1: Spring app (Build In-Container)](#22-versão-1-spring-app-build-in-container)
    - [2.3. Versão 2: Chat App (Build no Host)](#23-versão-2-chat-app-build-no-host)
    - [2.4. Versão 2: Spring Boot App (Build no Host)](#24-versão-2-spring-boot-app-build-no-host)
  - [3. Análise de Camadas (History)](#3-análise-de-camadas-history)
    - [3.1 Versão 1: Chat Server](#31-versão-1-chat-server)
    - [3.4. Versão 2: Spring boot](#34-versão-2-spring-boot)
  - [4. Implementação Multi-Stage Build (Versão 3)](#4-implementação-multi-stage-build-versão-3)
    - [4.1. Chat Server](#41-chat-server)
    - [4.2. Spring app](#42-spring-app)
  - [5 - Monitorização de Recursos em Tempo Real](#5---monitorização-de-recursos-em-tempo-real-1)
    - [5.1. Chat Server](#51-chat-server)
    - [5.2 Spring app](#52-spring-app)
  - [6. Docker Hub](#6-docker-hub)
    - [6.1. Autenticação](#61-autenticação)
    - [6.2 Tagging e Push](#62-tagging-e-push)
- [Parte 2 (Solução Alternativa)](#parte-2-solução-alternativa)
  - [1. Pré-requisitos](#1-pré-requisitos)
  - [2. Instalação do Podman Compose](#2-instalação-do-podman-compose)
  - [3. Execução e Validação da Solução Alternativa](#3-execução-e-validação-da-solução-alternativa)
  - [4. Orquestração de Serviços com Podman Compose](#4-orquestração-de-serviços-com-podman-compose)
  - [5. Conectividade de rede](#5-conectividade-de-rede)
    - [5.1 Health Check e Ordem de Arranque](#51-health-check-e-ordem-de-arranque)
  - [6. Configuração com Variáveis de Ambiente](#6-configuração-com-variáveis-de-ambiente)
  - [7. Verificação da Persistência de Dados (Volumes)](#6-verificação-da-persistência-de-dados-volumes)
- [Autoavaliação](#autoavaliação)



# Introdução ao Docker

O Docker é uma plataforma de virtualização ao nível do sistema operativo, ou contentorização, que permite que as aplicações partilhem o kernel do sistema operativo host em vez de executarem um sistema operativo convidado completo como numa máquina virtual tradicional.  
Como os contentores partilham o kernel, são leves, iniciam-se rapidamente e são fáceis de mover entre diferentes máquinas mantendo o isolamento entre si.  

Antes do Docker, implementar aplicações em diferentes ambientes era doloroso devido a conflitos de dependências, deriva de configuração e diferenças de sistema operativo, levando ao clássico problema "funciona na minha máquina".  
O Docker resolve isto padronizando o ambiente de execução e empacotando o código da aplicação com as suas dependências em imagens e contentores portáteis.  

---

## Porquê usar Docker

O Docker visa tornar a construção, distribuição e execução de aplicações mais previsível em desenvolvimento, testes e produção.  
Ao empacotar tudo o que a aplicação precisa em imagens, o Docker garante que o mesmo artefacto funciona da mesma forma em qualquer lugar.  

Principais benefícios:  
- **Portabilidade**: Os contentores funcionam em portáteis, servidores on-premise e plataformas cloud com mudanças mínimas.  
- **Consistência**: O ambiente dentro do contentor comporta-se igual em todas as fases do pipeline.  
- **Isolamento leve**: Múltiplos contentores partilham o kernel do host mas apenas veem os seus próprios processos, ficheiros e espaço de nomes de rede.  
- **Escalabilidade**: O Docker integra-se bem com orquestradores como Kubernetes e Docker Swarm para implementações em larga escala.  

---

## Arquitetura do Docker

O Docker segue uma arquitetura cliente-servidor composta por um cliente, um daemon e uma API REST.  
O daemon do Docker Engine (`dockerd`) é um serviço em segundo plano que gere imagens, contentores, redes e volumes.  

Componentes:  
- **Cliente Docker (CLI docker)**: Interface de linha de comandos para executar comandos como `docker build`, `docker run` e `docker pull`.  
- **Daemon Docker**: Processo servidor que recebe pedidos API do cliente e executa operações de contentor.  
- **API REST**: Interface HTTP usada pela CLI e outras ferramentas para comunicar com o daemon, via sockets Unix ou TCP.  

O cliente pode executar no mesmo host que o daemon ou ligar-se remotamente, importante para gerir servidores e workers CI/CD.  

---

## Imagens Docker

Uma imagem Docker é um blueprint só-leitura que define como construir e executar um contentor, incluindo código da aplicação, runtimes, bibliotecas, variáveis de ambiente e ficheiros de configuração.  
As imagens são construídas por múltiplas camadas, com cada instrução do Dockerfile a produzir uma nova camada sobreposta às anteriores.  

As imagens são imutáveis: uma vez construídas, não mudam, e qualquer modificação requer construir uma nova imagem.  
Esta imutabilidade é chave para a reprodutibilidade e facilita perceber o que está a executar em cada ambiente.  

Relação com contentores:  
- **Imagem**: Pacote estático e só-leitura, blueprint.  
- **Contentor**: Instância viva e executável criada a partir de uma imagem.  

---

## Contentores Docker

Um contentor Docker é uma instância leve e executável de uma imagem que corre como processo isolado no host, a qual aprtilha o kernel do sistema operativo do host.  
Os contentores permitem que diferentes aplicações, ou versões diferentes da mesma aplicação, corram lado a lado na mesma máquina sem interferirem entre si.  

Ao executar uma imagem, o Docker adiciona uma camada gravável sobre as camadas da imagem onde ocorrem todas as mudanças em tempo de execução.  
Se o contentor for removido, esta camada gravável e os seus dados são perdidos a menos que use volumes ou bind mounts para persistência.  

---

## Dockerfile: construção de imagens

Um Dockerfile é um ficheiro de texto usando uma linguagem específica de domínio que descreve como construir uma imagem Docker passo a passo.  
O daemon Docker lê o Dockerfile de cima para baixo e executa cada instrução para montar a imagem final.  

Instruções comuns:  
- `FROM`: Seleciona a imagem base.  
- `RUN`: Executa comandos numa nova camada de imagem.  
- `WORKDIR`: Define o diretório de trabalho.  
- `COPY`: Copia ficheiros do contexto de construção para a imagem.  
- `ENV`: Define variáveis de ambiente.  
- `EXPOSE`: Documenta as portas em que o contentor escuta.  
- `CMD`: Define o comando padrão que corre quando um contentor inicia.  

O Dockerfile é efetivamente o **código fonte** da imagem, permitindo construções automatizadas e repetíveis.  

---

## Construir e etiquetar imagens

Constrói imagens usando `docker build`, apontando para o diretório que atua como contexto de construção (normalmente contendo o Dockerfile).  
Usar `docker build -t nome:etiqueta .` dá à imagem construída um nome de repositório e etiqueta para versionar e referenciar precisamente.  

As etiquetas são rótulos legíveis como `1.0`, `1.1` ou `latest`, e múltiplas etiquetas podem apontar para o mesmo ID de imagem.  
A etiquetagem explícita é preferida em vez de depender de `latest` porque melhora a rastreabilidade e segurança de rollback.  

---

## Executar e gerir contentores

O comando `docker run` cria e inicia um novo contentor a partir de uma imagem.  
Por omissão, o contentor corre em foreground, mas pode usar `-d` para correr em modo destacado e libertar o terminal.  

Opções úteis:  
- `--name`: Atribui um nome legível em vez de um aleatório.  
- `-e` / `--env`: Define ou substitui variáveis de ambiente em tempo de execução.  
- `-p`: Publica portas do contentor para o host, ex: `-p 8080:80`.  

Outros comandos de ciclo de vida incluem `docker ps` para listar contentores, `docker container stop` para os parar graciosamente, e `docker container rm` para os remover.  

---

## Volumes e bind mounts para dados

Os contentores são efémeros, pelo que o Docker fornece volumes e bind mounts para persistir dados além da vida de um contentor.  
Os volumes são geridos inteiramente pelo Docker e armazenados fora do sistema de ficheiros do contentor, tornando-os portáteis e fáceis de fazer backup.  

Pode criar um volume nomeado com `docker volume create` e ligá-lo a um contentor com `-v nome_volume:/caminho/no/contentor`.  
Os bind mounts mapeiam um diretório do host diretamente no contentor, conveniente para desenvolvimento local onde quer acesso em tempo real a código fonte ou configs.  

---

## Fundamentos de rede no Docker

Cada contentor recebe uma interface de rede virtual, endereço IP, tabela de enrutamento e configuração DNS para se comunicar com outros contentores e sistemas externos.  
O Docker fornece vários drivers de rede, como `bridge` para comunicação contentor-a-contentor local e `host` para partilhar a pilha de rede do host.  

Por omissão, o Docker cria uma rede bridge que permite que contentores no mesmo host se comuniquem usando endereços IP ou nomes de contentor.  
Para tornar serviços acessíveis de fora, publica portas usando `-p porto_host:porto_contentor`, que configura uma regra de encaminhamento do host para o contentor.  

---

## Docker Hub e registos

Um registo Docker é um serviço onde as imagens são armazenadas e recuperadas, permitindo partilha e distribuição entre equipas e ambientes.  
O Docker Hub é o registo público por omissão, alojando imagens oficiais e repositórios criados por utilizadores que podem ser públicos ou privados.  

Comandos comuns:  
- `docker pull`: Descarrega uma imagem de um registo para a máquina local.  
- `docker push`: Carrega uma imagem local para um repositório de registo.  
- `docker login`: Autentica num registo para carregar ou descarregar imagens privadas.  

Etiquetar imagens com `utilizador/repositorio:etiqueta` é necessário ao carregar para o Docker Hub para o registo saber onde armazenar.  

---

## Comandos Docker essenciais

Alguns comandos mais usados:  
- `docker build`: Constrói uma imagem a partir de um Dockerfile.  
- `docker run`: Inicia um contentor a partir de uma imagem, com portas, variáveis de ambiente e volumes opcionais.  
- `docker pull`: Busca uma imagem de um registo.  
- `docker ps`: Lista contentores em execução.  
- `docker stop` / `docker start`: Para ou reinicia contentores.  
- `docker image ls`: Lista imagens locais.  
- `docker stats`: Mostra uso em tempo real de CPU, memória e E/S para contentores.  

Dominar estes comandos é suficiente para cobrir a maioria dos fluxos de trabalho diários de contentores em desenvolvimento e operações básicas.  

---



# Parte 1
O objetivo principal da Parte 1 deste trabalho é adquirir experiência prática com o Docker através da criação de imagens e contentores separados para cada uma das aplicações desenvolvidas na CA3. O trabalho foca-se na contentorização de duas aplicações distintas: a aplicação de Chat e a aplicação "Building REST services with Spring".


Para concretizar este objetivo, foram realizadas as seguintes tarefas:

- Criação de Imagens: Empacotamento dos servidores de ambas as aplicações para execução isolada dentro de contentores, garantindo a conectividade com clientes externos.


- Estratégias de Build (Spring App): Implementação de três versões distintas da solução para a aplicação Spring, visando comparar diferentes abordagens de construção:

    1. Compilação dentro do Dockerfile (Versão 1).

    2. Compilação no host e cópia do JAR (Versão 2).

    3. Utilização de Multi-stage builds para separar as fases de construção e execução (Versão 3).

- Análise e Monitorização: Utilização de ferramentas como docker history para inspecionar as camadas das imagens e o impacto das escolhas de build no tamanho final , bem como a monitorização do consumo de recursos (CPU, memória) em tempo real.

- Publicação: As imagens finais foram devidamente etiquetadas (tagged) e publicadas no Docker Hub.


## 1. Estratégias de build
Para cumprir os requisitos da Parte 1, foram implementadas três versões distintas da solução para ambas as aplicações (Chat Server e Spring Boot App):


__Versão 1: Build dentro do contentor__ 

O processo de compilação ocorre integralmente dentro do Dockerfile. A imagem clona o repositório, instala as ferramentas de build necessárias e compila o código fonte dentro do contentor.

__Versão 2: Build no Host + Cópia (Abordagem Manual)__ 


A compilação da aplicação é delegada para a máquina local (host). O Dockerfile apenas copia o artefacto compilado (ex: .jar) para uma imagem base leve.

### 1.1 -  Versão 1 (Chat Server)

Nesta primeira iteração, como foi mencionado, anteriormente, adotou-se uma estratégia de Build In-Container. Nesta abordagem, a imagem Docker não serve apenas como ambiente de execução (runtime), mas também como ambiente de desenvolvimento e compilação. O contentor é provisionado com todas as ferramentas necessárias para clonar o repositório, compilar o código fonte e executar o binário resultante.


#### 1.1.1 - Dockerfile (Chat app V1)
O ficheiro de configuração (Dockerfile) segue uma lógica sequencial de provisionamento de camadas:

__1- Definição do Sistema Base (FROM)__

Utiliza-se a imagem ubuntu:22.04 como camada fundacional. Esta escolha garante um sistema operativo completo, permitindo a instalação de pacotes via apt, mas acarreta um aumento significativo no tamanho final da imagem.

![dockerfilechat](imagens/chatFROM.png)


__2- Provisionamento de Dependências (RUN)__

Através do gestor de pacotes, executa-se uma instrução combinada para garantir eficiência:

-  Instala o git (controlo de versões), openjdk-17-jdk (kit de desenvolvimento Java) e dos2unix (normalização de ficheiros).

- O comando rm -rf /var/lib/apt/lists/* é executado na mesma camada para remover as listas de índices do apt que foram descarregadas. Isto é crucial para reduzir o tamanho final da imagem, descartando ficheiros temporários que não são necessários após a instalação.

![dockerfilechat](imagens/chatRUN.png)

__3- Gestão de Credenciais e Variáveis (ARG & ENV)__

- Credenciais: São definidos argumentos (ARG) para injetar o GIT_USERNAME e GIT_TOKEN de forma segura.

    ![dockerfilechat](imagens/chatARGENV.png)

- Estrutura de Diretorias: Como o repositório contém múltiplos projetos, foram definidas variáveis de ambiente (ENV) para mapear os caminhos exatos:

    - LOCAL_REP: Define onde o repositório será clonado dentro do contentor.

    - CHAT_PATH: Aponta especificamente para a subpasta da aplicação de Chat (.../CA2/part1/gradle_basic_demo). Isto garante que os comandos seguintes atuam sobre o projeto correto e não na raiz do repositório.

        ![dockerfilechat](imagens/chatENV.png)



__4- Clonagem e Navegação (WORKDIR)__

 O processo ocorre em dois tempos:

- Define-se o diretório base (WORKDIR /app) e clona-se o repositório remoto.

    ![dockerfilechat](imagens/chatCLONE.png)

- Altera-se o contexto de trabalho para a pasta específica da aplicação (WORKDIR $CHAT_PATH). Esta mudança é obrigatória para que o comando de build encontre o ficheiro build.gradle correto.

    ![dockerfilechat](imagens/chatWORKDIR.png)

__5- Declaração de Interface de Rede (EXPOSE)__

Documenta a porta onde o serviço escuta conexões. Serve como metadado essencial para configurar o mapeamento de rede, indicando qual a porta que deve ser publicada para o host no momento da execução

![dockerfilechat](imagens/chatEXPOSE.png)


__6- Compilação do Artefacto (RUN ./gradlew build)__

Este bloco de comandos prepara o script de construção e executa a compilação:

- Normalização (dos2unix): O comando dos2unix gradlew converte as quebras de linha do formato Windows (CRLF) para o formato Linux (LF). Isto é crucial para evitar erros de sintaxe (como \r: command not found) quando o script é executado dentro do contentor Ubuntu.

- Permissões de Execução (chmod +x): Atribui permissões de execução ao script gradlew, garantindo que o sistema operativo do contentor o reconhece como um executável.

- Build (./gradlew build): Inicia o Gradle Wrapper, que descarrega automaticamente a versão correta do Gradle e as dependências do projeto, compilando o código fonte num artefacto .jar final.

    ![dockerfilechat](imagens/chatBUILD.png)


__7- Definição do Entrypoint (CMD)__

A instrução final define o processo principal do contentor. O comando foi decomposto nos seguintes argumentos:

- "java": Invoca a Java Virtual Machine (JVM). É o executável base necessário para correr qualquer aplicação Java.

- "-cp": Abreviação de Classpath. Esta flag indica à JVM onde deve procurar as classes e pacotes compilados necessários para a execução.

- "build/libs/basic_demo-0.1.0.jar": É o caminho relativo para o ficheiro .jar (Java ARchive) gerado no passo anterior (./gradlew build). Este ficheiro contém todo o código compilado da aplicação.

- "basic_demo.ChatServerApp": É o Fully Qualified Name da classe principal. Indica à JVM que deve procurar a classe ChatServerApp dentro do pacote basic_demo e executar o método public static void main encontrado lá.

- "59001": Este é um argumento de linha de comandos passado diretamente para a aplicação. O método main do código Java receberá este valor para configurar a porta onde o servidor de chat ficará à escuta.

    ![dockerfilechat](imagens/chatCMD.png)


#### 1.1.2 - Docker build

Para transformar a definição do Dockerfile numa aplicação funcional, foram executados os seguintes comandos no terminal (PowerShell):
```
docker build -f Dockerfile_chatserver --build-arg GIT_USERNAME=$env:GIT_USERNAME --build-arg GIT_TOKEN=$env:GIT_TOKEN -t chatgradle:1.0 .
```

Este comando instrui o Docker Engine a criar a imagem, utilizando os seguintes parâmetros específicos:

- -f Dockerfile_chatserver: Especifica o nome do ficheiro de configuração a utilizar. Como o ficheiro não tem o nome padrão (Dockerfile), esta flag é obrigatória para indicar o caminho correto.

- --build-arg ...: Injeta variáveis no processo de construção. A sintaxe $env:VAR (PowerShell) é utilizada para passar as credenciais do Git armazenadas nas variáveis de ambiente do sistema para os argumentos ARG definidos dentro do Dockerfile, mantendo a segurança.

- -t chatgradle:1.0: Aplica uma "etiqueta" (Tag) à imagem gerada. Define o nome do repositório como chatgradle e a versão como 1.0, facilitando a sua identificação posterior.

- . (Ponto final): Define o contexto de build. Indica ao Docker que deve procurar os ficheiros (como o Dockerfile) na diretoria atual.

![dockerfilechat](imagens/dockerBuildOutput1.png)


#### 1.1.3 - Docker run

```
docker run --name chatgradleV1 -p 59001:59001 chatgradle:1.0
```

Após a criação da imagem, este comando inicia uma instância isolada (contentor):

- --name chatgradleV1: Atribui um nome humanamente legível ao contentor. Isto facilita a gestão futura (ex: para parar ou remover o contentor usando `docker stop chatgradleV1` em vez do ID aleatório).

- -p 59001:59001: Mapeia a porta 59001 do host para a porta 59001 do contentor, permitindo o acesso externo à aplicação Java em execução no container.

- chatgradle:1.0: Identifica qual a imagem base que deve ser utilizada para iniciar este contentor.

Após o chat server estar a funcionar, o cliente foi acedido através de outra janela no powershell


  ![dockerfilechat](imagens/dockerRun1.0.png)

  ![dockerfilechat](imagens/chatServerPowershell.png)

  ![dockerfilechat](imagens/chatServer.png)

### 1.2 - Versão 1 (Spring app)

Para a primeira versão do Dockerfile da Sprig app, o processo da criação do ficheiro Dockerfile foi muito semelhante ao ponto anterior, pelo que serão focadas apenas as partes distintas.

#### 1.2.1 - Dockerfile (Spring app)

Tal como já visto, o ficheiro de configuração (Dockerfile) segue também uma lógica sequencial de provisionamento de camadas para permitir compilar e executar a aplicação Building REST services with Spring totalmente dentro do contentor.

---

__1- Gestão de Credenciais e Variáveis (ARG & ENV)__

![dockerfile_spring_v1](imagens/dockerfile_spv1_1.png)

Para aceder ao repositório privado e organizar os caminhos internos da aplicação, recorreu‑se mais uma vez a argumentos de build e variáveis de ambiente:

- **Credenciais:**  
  Foram definidos argumentos (`ARG GIT_USERNAME` e `ARG GIT_TOKEN`) para injetar, de forma parametrizada, as credenciais necessárias ao acesso ao repositório GitHub. Estes argumentos foram depois usados para construir a variável `REMOTE_REP` com a URL completa do repositório.

  

- **Estrutura de Diretorias:**  
  Como o repositório contém múltiplos projetos, definiram‑se variáveis de ambiente (`ENV`) para mapear os caminhos exatos:
  - `LOCAL_REP`: definiu o caminho onde o repositório seria clonado dentro do contentor.
  - `SPRING_PATH`: apontou especificamente para a subpasta da aplicação Spring (`.../CA2/part2`). Este mapeamento garantiu que os comandos seguintes atuavam sobre o projeto correto e não sobre a raiz do repositório.

  

---

__2- Clonagem e Navegação (WORKDIR & RUN)__

![dockerfile_spring_v1](imagens/dockerfile_spv1_2.png)

O processo de obtenção do código e navegação pelas pastas ocorreu em dois tempos:

- Definiu‑se o diretório base com `WORKDIR /app` e, a partir daí, executou‑se o `git clone $REMOTE_REP` para clonar o repositório remoto para dentro do contentor.

- De seguida, alterou‑se o contexto de trabalho para a pasta específica da aplicação Spring (`WORKDIR $SPRING_PATH`). 
Esta mudança foi obrigatória para que o comando de build encontrasse o `build.gradle` correto e o wrapper Gradle (`gradlew`) da aplicação.

---

__3- Declaração de Interface de Rede (EXPOSE)__

A instrução `EXPOSE 8080` documentou a porta onde o serviço HTTP da aplicação Spring Boot escuta conexões. 
Esta informação serve como metadado essencial para configurar o mapeamento de rede, indicando que, no momento da execução (`docker run`), deverá ser publicada a porta 8080 do contentor para o host.

---

__4- Compilação do Artefacto (RUN ./gradlew build)__

O bloco de comandos responsável pela compilação preparou o Gradle wrapper e executou o build da aplicação:

- **Normalização (dos2unix):**  
  O comando `dos2unix gradlew` converteu as quebras de linha do script `gradlew` do formato Windows (CRLF) para o formato Linux (LF). Esta conversão foi crucial para evitar erros de sintaxe (como `\r: command not found`) quando o script era executado dentro do contentor Ubuntu.

- **Permissões de Execução (chmod +x):**  
  O comando `chmod +x gradlew` atribuiu permissões de execução ao script `gradlew`, garantindo que o sistema operativo do contentor o reconhecia como um executável válido.

- **Build (`./gradlew build`):**  
  A execução de `./gradlew build` iniciou o Gradle Wrapper, que tratou de descarregar automaticamente a versão correta do Gradle e todas as dependências do projeto, compilando o código fonte e produzindo o artefacto final `.jar` da aplicação (`app/build/libs/app-0.1.0.jar`).


---

__5- Definição do Entrypoint (CMD)__

A instrução final `CMD ["java", "-jar", "app/build/libs/app-0.1.0.jar"]` definiu o processo principal do contentor. O comando pode ser decomposto nos seguintes elementos:

- `"java"`: invoca a Java Virtual Machine (JVM), executável base necessário para correr qualquer aplicação Java.
- `"-jar"`: indica à JVM que deve executar um ficheiro JAR como aplicação principal.
- `"app/build/libs/app-0.1.0.jar"`: caminho relativo para o ficheiro JAR gerado no passo de build. Este ficheiro contém o código compilado da aplicação Spring Boot, incluindo o ponto de entrada configurado pelo próprio Spring.

Ao definir este `CMD`, garantiu‑se que, sempre que o contentor é iniciado, a aplicação Spring Boot arranca automaticamente na porta 8080, utilizando o artefacto produzido na fase de compilação.


#### 1.2.2 - Docker build

Para transformar a definição do Dockerfile da aplicação Spring numa imagem funcional, foi utilizado o seguinte comando no terminal (PowerShell):

```powershell
docker build -f Dockerfile_springapp --build-arg GIT_USERNAME=$env:GIT_USERNAME --build-arg GIT_TOKEN=$env:GIT_TOKEN -t springapp:1.0 .
```

![dockerfile_spring_v1](imagens/dockerbuild_springapp_v1.png)
Este comando instruiu o motor Docker a criar a imagem, utilizando os seguintes parâmetros específicos:

- `-f Dockerfile_springapp`: especificou o nome do ficheiro de configuração a utilizar. Como o ficheiro não tinha o nome padrão (`Dockerfile`), esta flag foi necessária para indicar explicitamente o ficheiro correto.

- `--build-arg ...`: injetou variáveis no processo de construção. A sintaxe `$env:VAR` (PowerShell) foi utilizada para passar as credenciais do Git armazenadas nas variáveis de ambiente do sistema para os argumentos `ARG` definidos dentro do Dockerfile, permitindo aceder ao repositório privado sem expor as credenciais no ficheiro.

- `-t springapp:1.0`: aplicou uma *tag* à imagem gerada. Definiu o nome do repositório como `springapp` e a versão como `1.0`, facilitando a identificação e referência desta imagem em comandos posteriores (`docker run`, `docker tag`, etc.).

- `.` (ponto final): definiu o contexto de build. Indicou ao Docker que deveria procurar os ficheiros necessários (incluindo o `Dockerfile_springapp` e quaisquer recursos referenciados) na diretoria atual.


#### 1.2.3 - Docker run

Depois de criada a imagem, a aplicação Spring foi arrancada dentro de um contentor através do seguinte comando:

```
docker run --name springappV1 -p 8080:8080 springapp:1.0
```

![dockerfile_spring_v1](imagens/springapp_dockerrun_v1.png)

Este comando criou e iniciou uma instância isolada (contentor) com base na imagem anteriormente construída:

- `--name springappV1`: atribuiu um nome legível ao contentor. Esta designação facilitou operações posteriores, como parar (`docker stop springappV1`) ou remover (`docker rm springappV1`) o contentor sem necessidade de usar o ID gerado automaticamente.

- `-p 8080:8080`: mapeou a porta 8080 do host para a porta 8080 do contentor, permitindo aceder à aplicação Spring Boot a partir do exterior (por exemplo, através do browser em `http://localhost:8080`).

- `springapp:1.0`: identificou a imagem a utilizar para criar o contentor, correspondendo à imagem construída na etapa anterior.

Após o arranque do contentor, a aplicação Spring Boot iniciou com sucesso, apresentou os logs de arranque no terminal e ficou disponível para receber pedidos HTTP na porta definida.


![dockerfile_spring_v1](imagens/springapp_v1_docker.png)

### 1.3 - Versão 2 (Chat app)

Na segunda versão da aplicação de **Chat**, adotou‑se uma abordagem baseada em artefacto pré‑compilado, de forma a que o JAR passasse a ser gerado previamente na máquina de desenvolvimento (Host) manualmente.

A imagem Docker passou, assim, a funcionar apenas como ambiente de execução (*runtime*), o que permitiu reduzir de forma significativa o tamanho final da imagem e simplificar o processo de construção.

#### 1.3.1 - Dockerfile (Chat app V2)

O ficheiro de configuração foi ajustado para um cenário de produção, removendo todas as ferramentas de desenvolvimento e mantendo apenas o necessário para correr a aplicação:


![chat_v2](imagens/dockerfile_chatv2.png)

Explicação dos elementos principais:

- __FROM eclipse-temurin:17-jre-alpine__

  - Utiliza o **JRE (Java Runtime Environment)** em vez do JDK completo, incluindo apenas o que é necessário para executar aplicações Java.
  - Baseia‑se em **Alpine Linux**, uma distribuição minimalista, o que contribui para uma imagem bastante leve e com menor superfície de ataque.

- __WORKDIR /app__

  - Define `/app` como diretório de trabalho dentro do contentor.
  - Garante que os comandos seguintes (e o processo de arranque) são executados a partir desta pasta.

- __COPY build/libs/basic_demo-0.1.0.jar app.jar__

  - Copia o artefacto JAR já compilado no host (`build/libs/basic_demo-0.1.0.jar`) para dentro da imagem.
  - O ficheiro é colocado em `/app` e renomeado para `app.jar`, simplificando o comando de execução.

- __EXPOSE 59001__

  - Documenta a porta em que o servidor de chat ficará à escuta.
  - Indica que, ao correr o contentor, deverá ser feito o mapeamento da porta 59001 para permitir acessos externos.

- __CMD ["java", "-cp", "app.jar", "basic_demo.ChatServerApp", "59001"]__

  - Define o comando de arranque do contentor.
  - Invoca a JVM, define o *classpath* para `app.jar`, especifica a classe principal (`basic_demo.ChatServerApp`) e passa a porta `59001` como argumento, permitindo iniciar o servidor de chat nessa porta.

#### 1.3.2 - Docker build & Docker run

Após compilar o projeto localmente com `./gradlew build`, procedeu‑se à construção da imagem Docker com:

```bash
docker build -f Dockerfile_chatgradle -t chatgradle:2.0 .
```

Neste comando:

- `-f Dockerfile_chatgradle` indicou explicitamente o ficheiro Dockerfile a utilizar.  
- `-t chatgradle:2.0` atribuiu à imagem o nome `chatgradle` e a tag `2.0`.  
- O ponto final (`.`) definiu a diretoria atual como contexto de build, de onde foi lido o JAR compilado.

Concluída a construção da imagem, arrancou‑se o contentor com:

```bash
docker run --name ChatappV2 -p 59001:59001 chatgradle:2.0
```

Este comando:

- Criou um contentor com o nome `ChatappV2`, facilitando a sua gestão posterior.  
- Mapeou a porta 59001 do host para a porta 59001 do contentor, permitindo aceder ao servidor de chat através de `localhost:59001`.  
- Utilizou a imagem `chatgradle:2.0` construída na etapa anterior.

Com o contentor em execução, o servidor de chat ficou acessível a partir do host, permitindo estabelecer ligações de clientes e validar o correto funcionamento da aplicação nesta versão baseada em artefacto pré‑compilado.

![chat_v2](imagens/podman_chatgradle_runClient_v2.png)

### 1.4 - Versão 2 (Spring app)

Nesta segunda iteração, alterou-se a estratégia para uma abordagem de distribuição de Artefacto Pré-Compilado. Ao contrário da Versão 1, onde o contentor era responsável por todo o ciclo de vida (clone e build), aqui a aplicação já foi compilada na máquina do programador (Host).

![Springappv2](imagens/buildHostSpring.png)

A imagem Docker serve estritamente como ambiente de execução (runtime), o que resulta numa imagem final significativamente mais leve e segura.

#### 1.4.1 - Dockerfile (Spring app V2)

O ficheiro de configuração foi otimizado para produção, eliminando ferramentas de desenvolvimento desnecessárias:

![Springappv2](imagens/DockerfileV2SPRING.png)

Explicação dos elementos:

- __FROM eclipse-temurin:17-jre-alpine:__

    - JRE (Java Runtime Environment): Inclui apenas o necessário para correr Java, excluindo o compilador e ferramentas de desenvolvimento (JDK), reduzindo o tamanho.

    - Alpine Linux: Uma distribuição Linux extremamente minimalista (aprox. 5MB base). Isto reduz a "superfície de ataque" (menos pacotes instalados significam menos vulnerabilidades potenciais) e otimiza a transferência da imagem pela rede.

- __COPY devops.../app-0.1.0.jar /app/__: Copia o ficheiro JAR compilado (o artefato da aplicação Spring Boot) da máquina local para dentro da pasta /app/ no contentor.

- __EXPOSE 8080__: Documenta que o contentor irá escutar na porta 8080.

- __CMD ["java", "-jar", "app-0.1.0.jar"]__ Define o comando que arranca a aplicação. Executa o Java para iniciar o ficheiro JAR que acabámos de copiar.

#### 1.4.2 - Docker build & Docker Run

Para transformar a definição do Dockerfile e o artefacto JAR numa imagem funcional, executou-se o seguinte comando no terminal:

```
docker build -f Dockerfile_springboot -t springboot:2.0 .
```



Após a construção bem-sucedida da imagem, iniciou-se o contentor com o seguinte comando:

```
docker run --name SpringappV2 -p 8080:8080 springboot:2.0
```

![alt text](imagens/springappRunV2.png)

Após a execução do comando, a aplicação Spring Boot inicializou com sucesso, apresentando os logs de arranque na consola. Dado que o mapeamento de portas foi configurado corretamente, a aplicação ficou imediatamente acessível a partir da máquina anfitriã. Ao navegar para o endereço http://localhost:8080 num browser, foi possível verificar que o serviço estava ativo.

![alt text](imagens/restpointSpringRunV2.png)




## 2 - Docker history
Para compreender o impacto das diferentes estratégias de construção no tamanho final e na composição das imagens, utilizou-se o comando `docker history`. Esta ferramenta permite inspecionar a pilha de camadas (layers) que compõem uma imagem e identificar o tamanho de cada instrução.

### 2.1 - Análise da Versão 1 (Chat Server )

Executou-se o seguinte comando para inspecionar a primeira versão:
```
docker history chatgradle:1.0
```
![alt text](imagens/dockerhist1.1.png)



Ao analisar o histórico, identificam-se três grandes fatores críticos que contribuem para o tamanho excessivo da imagem (total superior a 1.1 GB):

__1- Camada de Dependências de Desenvolvimento (738MB)__

```
RUN ... apt-get install ... openjdk-17-jdk git ...
```
Esta é a camada mais crítica. Ocupa 738MB porque instala o JDK completo (compilador e ferramentas de debug), o Git e todas as suas dependências do sistema operativo.

__2- Camada de Compilação e Cache (169MB)__
```
RUN ... ./gradlew build
```
Esta camada de 169MB contém não só o artefacto compilado (.jar), mas também todos os ficheiros temporários gerados pelo Gradle e as bibliotecas descarregadas para a cache interna ~/.gradle. Numa imagem otimizada, apenas o .jar final deveria persistir.

__3- Camada de Código Fonte (119MB)__:
```
RUN ... git clone ...
```
A clonagem do repositório adiciona 119MB à imagem. 

__4- Imagem Base (87.5MB)__
```
ADD file:... (Camada Ubuntu)
```
A base ubuntu:22.04 adiciona cerca de 87.5MB. Embora não seja o maior componente, é significativamente maior que uma base Alpine (~5MB).


### 2.2 - Análise da versão 2 (Spring app)
Nesta etapa, inspecionou-se a imagem construída a partir do artefacto pré-compilado (estratégia de injeção de JAR).
```
docker history springapp:2.0
```
![alt text](imagens/dockerhistoryv2.png)

Ao contrário da versão anterior, esta imagem apresenta uma estrutura muito mais eficiente e limpa. O tamanho total ronda os 245 MB (uma redução de quase 80% em comparação com os 1.1GB da Versão 1).

Destacam-se três componentes fundamentais:

__1- Camada de Aplicação (59.6 MB)__
```
COPY devops...
```
Esta camada corresponde exclusivamente ao ficheiro .jar da aplicação. Ao contrário da V1, não existem camadas de código-fonte, histórico do Git ou ficheiros temporários de build. O tamanho da camada reflete o tamanho real do binário da aplicação.

__2- Ambiente de Execução JRE (140 MB)__
```
RUN ... ARCH="$(apk ...
```
Esta camada provém da imagem base eclipse-temurin. Contém o Java Runtime Environment necessário para executar a aplicação. Embora ocupe um espaço considerável, é significativamente menor e mais segura que a instalação completa do JDK (738 MB) observada na Versão 1, pois não inclui compiladores (javac) nem ferramentas de depuração.

__3- Sistema Operativo Base (8.99 MB)__
```
ADD alpine...
```
A utilização do Alpine Linux demonstra a sua eficiência. Ocupa apenas 8.99 MB, em contraste gritante com os 87.5 MB da base Ubuntu da Versão 1. 

## 3 - Versão 3: Multi-Stage

Nesta terceira iteração, adotou-se a arquitetura de Multi-Stage Build. Esta abordagem permite segregar o ambiente de compilação do ambiente de execução dentro de um único Dockerfile.

O processo divide-se estrategicamente em duas fases:

- Estágio de Construção (Stage 1): Utiliza-se uma imagem base completa, equipada com todo o toolchain de desenvolvimento necessário para compilar o código-fonte.

- Estágio de Execução (Stage 2): Transfere-se apenas o artefacto binário resultante para uma imagem final minimalista e otimizada.

O resultado é a produção de imagens finais significativamente mais leves e seguras, assegurando simultaneamente a autonomia e reprodutibilidade do processo de compilação.

### 3.1 - Chat Server

O ficheiro de configuração da aplicação de **Chat** também foi reestruturado para usar um *multi‑stage build*. Tal como na Spring app, a imagem divide‑se em dois estágios distintos, em que cada bloco `FROM` inicia um novo contexto de construção.

---

#### 3.1.1 - STAGE 1: Ambiente de Construção (builder)

O primeiro estágio funciona como ambiente de desenvolvimento efémero. O objetivo é compilar o código da aplicação de Chat, independentemente do tamanho que esta imagem intermédia atinja, uma vez que não será utilizada em produção.

![stage1_chat](imagens/dockerfile_chatv3_build.png)

__1- Definição do Builder com Alias__

A instrução `FROM ubuntu:22.04 AS builder` é o ponto de partida deste estágio:

- Inicializa uma imagem Ubuntu completa, com suporte ao gestor de pacotes `apt`, permitindo instalar todas as ferramentas necessárias ao build.
- O sufixo `AS builder` atribui um alias lógico a este estágio. Este nome é usado mais tarde, no segundo estágio, para referenciar os artefactos gerados aqui (nomeadamente o JAR), permitindo a sua extração através de `COPY --from=builder`.

__2- Provisionamento de Ferramentas (RUN)__

Neste estágio, procede‑se à instalação do *toolchain* completo:

- Instala‑se `git`, `openjdk-17-jdk` e `dos2unix`.
- Tal como na Spring app, o foco aqui não é otimizar o tamanho, mas garantir que todas as dependências de compilação estão disponíveis. Qualquer “inchaço” de imagem (*image bloat*) gerado por estas instalações é aceitável, porque este estágio será descartado após o build.

__3- Injeção de Credenciais e Clone (ARG & ENV)__

Para obter o código‑fonte da aplicação de Chat, recorre‑se a argumentos de construção e variáveis de ambiente:

- Utilizam‑se `ARG GIT_USERNAME` e `ARG GIT_TOKEN` para receber, de forma segura, as credenciais necessárias ao acesso ao repositório privado.
- Com estes argumentos, constrói‑se a variável `REMOTE_REP`, contendo a URL completa do repositório Git.
- Definem‑se ainda variáveis como `LOCAL_REP` e `CHAT_PATH`, que organizam a estrutura de diretórios dentro do contentor e apontam diretamente para a subpasta da aplicação de Chat (`.../CA2/part1/gradle_basic_demo`).

Estas definições asseguram que a clonagem e o build incidem exatamente sobre o projeto correto.

__4- Clonagem e Navegação (WORKDIR & RUN)__

- Define‑se `WORKDIR /app` como diretório base para as operações de construção.
- Executa‑se `git clone $REMOTE_REP` para clonar o repositório privado para dentro do contentor.
- Em seguida, altera‑se o diretório de trabalho para `WORKDIR $CHAT_PATH`, garantindo que os comandos subsequentes são executados no contexto da aplicação de Chat (onde se encontram o `build.gradle` e o `gradlew`).

__5- Compilação do Artefacto (Gradle Build)__

Com o código já presente no contentor e no diretório correto:

- Converte‑se o `gradlew` para formato Unix (`dos2unix gradlew`) e atribuem‑se permissões de execução (`chmod +x gradlew`), evitando problemas de execução resultantes de quebras de linha em formato Windows.
- Executa‑se `./gradlew build`. O Gradle trata de descarregar as dependências necessárias da internet e compilar o código‑fonte.
- O resultado final deste estágio é um ficheiro `.jar` da aplicação de Chat, localizado na pasta `build/libs/basic_demo-0.1.0.jar`.

---

#### 3.1.2 - STAGE 2: Ambiente de Execução (Runtime)

O segundo estágio define a imagem final que será efetivamente utilizada em produção. Aqui, reaproveita‑se apenas o artefacto compilado no estágio anterior, descartando todo o ambiente de desenvolvimento.


![multistage_chat](imagens/dockerfile_chatv3_run.png)


__1- Inicialização do Ambiente Runtime (FROM)__

A instrução `FROM eclipse-temurin:17-jre-alpine` inicia um novo contexto:

- Abandona por completo o ambiente de construção, incluindo o Ubuntu, o JDK, o git e quaisquer caches de compilação.
- Passa a utilizar uma base Alpine Linux com JRE, garantindo uma imagem final minimalista, leve e adequada para executar a aplicação em produção.

__2- Definição do Diretório de Trabalho (WORKDIR)__

- Define‑se `WORKDIR /app` como diretório de trabalho para o runtime.  
- A aplicação e o comando de arranque passam a operar a partir desta pasta.

__3- Extração do Artefacto (COPY --from)__

Através da instrução `COPY --from=builder`:

- Transfere‑se apenas o binário compilado (o JAR da aplicação de Chat) do primeiro estágio para o segundo.
- Copia‑se o ficheiro `build/libs/basic_demo-0.1.0.jar` gerado no builder para dentro do runtime, com o nome `app.jar`.

Este padrão elimina todo o *overhead* de desenvolvimento, garantindo que a imagem final contém apenas o que é estritamente necessário para executar o servidor de chat.

__4- Execução (EXPOSE & CMD)__

- `EXPOSE 59001` documenta a porta onde o servidor de chat estará à escuta dentro do contentor.
- A instrução `CMD ["java", "-cp", "app.jar", "basic_demo.ChatServerApp", "59001"]` define o comando de arranque da JVM:
  - Configura o *classpath* para `app.jar`.
  - Indica a classe principal `basic_demo.ChatServerApp`.
  - Passa a porta `59001` como argumento, permitindo ao servidor iniciar‑se nessa porta.

A utilização de uma imagem puramente de runtime resulta num arranque mais rápido, numa imagem substancialmente mais pequena e numa gestão de recursos mais eficiente.

---

### 3.1.3 - Docker build & Docker run

Tal como na aplicação Spring, o processo de construção multi‑stage do Chat requer a injeção de credenciais, uma vez que o Stage 1 realiza internamente a clonagem do repositório e a compilação.

Para construir a imagem multi‑stage do Chat, foi executado o seguinte comando:

```powershell
docker build -f Dockerfile_multistage_chatgradle --build-arg GIT_USERNAME=$env:GIT_USERNAME --build-arg GIT_TOKEN=$env:GIT_TOKEN -t chatgradle:3.0 .
```
Neste comando:

- `-f Dockerfile_multistage_chatgradle` indicou explicitamente o ficheiro Dockerfile multi‑stage a utilizar.  
- `--build-arg GIT_USERNAME=...` e `--build-arg GIT_TOKEN=...` forneceram ao estágio *builder* as credenciais necessárias para clonar o repositório privado.  
- `-t chatgradle:3.0` atribuiu à imagem o nome `chatgradle` e a *tag* `3.0`.  
- O ponto final (`.`) definiu a diretoria atual como contexto de build, a partir da qual foram lidos o Dockerfile e os restantes ficheiros de suporte.

Para instanciar o contentor a partir da imagem criada, foi utilizado o comando:

```bash
docker run --name ChatappV3 -p 59001:59001 chatgradle:3.0
```

Este comando:

- Criou um contentor com o nome `ChatappV3`, facilitando a sua identificação e gestão (parar, iniciar, remover).  
- Mapeou a porta 59001 do host para a porta 59001 do contentor, permitindo aceder ao servidor de chat através de `localhost:59001`.  
- Utilizou a imagem `chatgradle:3.0` construída na etapa anterior.

Após o arranque do contentor, a aplicação de Chat inicializou com sucesso e ficou acessível a partir do host, permitindo estabelecer ligações de clientes e validar o correto funcionamento da solução baseada em *multi‑stage build*.

### 3.2 - Docker file (Spring app)

O ficheiro de configuração distingue-se pela sua estrutura bipartida, onde cada bloco FROM inicia um novo estágio de construção.

#### 3.2.1 - STAGE 1: O Ambiente de Construção (builder)

Este primeiro estágio atua como um ambiente de desenvolvimento efémero. O seu objetivo é compilar o código, independentemente do tamanho que a imagem atinja.

![alt text](imagens/stageBuildSpring-1.png)

__1- Definição do Builder com Alias__

A instrução FROM ubuntu:22.04 AS builder é fundamental.

- Inicializa uma imagem Ubuntu completa.

- `<AS builder>`: Atribui um nome lógico (alias) a este estágio. Este nome será utilizado mais tarde para referenciar os ficheiros gerados aqui, permitindo a sua extração.

__2- Provisionamento de Ferramentas (RUN)__

Instala-se o toolchain completo (git, openjdk-17-jdk, dos2unix). Nesta fase, não há preocupação com o tamanho da imagem ("image bloat"), pois toda esta camada será descartada no final. O foco é garantir que todas as dependências necessárias para a compilação estão presentes.

__3- Injeção de Credenciais e Clone (ARG & ENV)__

Para obter o código-fonte, utilizam-se argumentos de construção (ARG) para receber o `<GIT_USERNAME>` e `<GIT_TOKEN>` de forma segura.

- Estas credenciais são usadas para clonar o repositório privado para dentro do contentor.

- Define-se também a estrutura de diretorias (ENV LOCAL_REP, etc.) para organizar o projeto internamente.

__4- Configuração Dinâmica (Versão e Metadados)__

- RUN echo ... > application.properties: Este comando gera ou sobrescreve o ficheiro de propriedades da aplicação antes da compilação.

Permite injetar metadados dinâmicos (como a versão da app ou a data do build) diretamente no código que vai ser compilado.

__5- Compilação do Artefacto (Gradle Build)__

Executa-se o comando ./gradlew build. O Gradle descarrega as dependências da internet e compila o código-fonte. O resultado final deste estágio é um ficheiro .jar localizado na pasta build/libs/.


#### 3.2.2 - STAGE 2: O Ambiente de Execução (Runtime)

Este estágio define a imagem final que será efetivamente utilizada em produção.

![stage2](imagens/stage2buildspring.png)

__1- Inicialização do Ambiente Runtime (FROM)__

A instrução `<FROM eclipse-temurin:17-jre-alpine>` inicia um novo contexto, descartando integralmente o ambiente de construção anterior (ferramentas e código-fonte). Adota-se uma base Alpine Linux com JRE, garantindo uma imagem minimalista.

__7- Extração do Artefacto (COPY --from)__

Através da flag `--from=builder`, transfere-se apenas o binário compilado (.jar) do estágio anterior. Esta abordagem elimina todo o overhead de desenvolvimento, assegurando que a imagem final contém estritamente o necessário para a execução da aplicação.

__8- Execução (EXPOSE & CMD)__

 Define-se a porta 8080 e o comando de arranque da JVM. A utilização de uma imagem puramente de runtime resulta num arranque mais rápido e numa gestão de recursos mais eficiente.

 ### 3.3 - Docker build & Docker run

 O processo de construção Multi-Stage requer a injeção de credenciais, pois o Stage 1 realiza a clonagem e compilação internamente.

```
docker build -f Dockerfile_multistage_springapp --build-arg GIT_USERNAME=$env:GIT_USERNAME --build-arg GIT_TOKEN=$env:GIT_TOKEN -t springapp:3.0 .
 ```

 ![alt text](imagens/dockerbuildSpringV3.png)

Para instanciar o contentor a partir da imagem criada, executou-se:
```
docker run --name SpringappV3 -p 8080:8080 springapp:3.0
```

![alt text](imagens/runSpringBootV3.png)

A aplicação inicializou com sucesso e ficou acessível em http://localhost:8080.


## 4 - Monitorização de Recursos em Tempo Real
Para garantir a estabilidade e performance das aplicações contentorizadas, é essencial monitorizar o consumo de recursos. O Docker fornece uma ferramenta nativa para este propósito: o comando docker stats. Esta ferramenta apresenta um fluxo contínuo (live stream) de métricas de telemetria para todos os contentores em execução.

Com a aplicação spring app em execução, abriu-se um novo terminal e executou-se o seguinte comando:
```
docker stats
```

![alt text](imagens/dockerstats1.png)


Análise dos Resultados:

- Memória (234.1 MiB): O consumo situa-se dentro dos parâmetros normais para uma aplicação Spring Boot (JVM + Tomcat). Com apenas 6.07% da memória disponível ocupada, a aplicação demonstra ser leve.

- CPU (0.35%): O valor residual confirma que o contentor está em estado de repouso (idle), sem consumir processamento desnecessário, validando a eficiência da base Alpine.

- Estabilidade: Os baixos valores de I/O e o número controlado de threads (44 PIDs) indicam que a imagem Multi-Stage é estável e adequada para produção.


## 5 - Docker Hub

Após a construção e validação local das imagens, a etapa final do ciclo de vida do contentor é a publicação num registo remoto. Utilizou-se o Docker Hub, o serviço oficial de registo de imagens, permitindo o armazenamento, versionamento e distribuição centralizada dos artefactos gerados.

### 5.1 - Autenticação e Preparação das Imagens

Para efetuar a publicação (push) no Docker Hub, é mandatório que as imagens sigam a nomenclatura padrão username/repository:tag. Como as imagens foram criadas localmente apenas com nomes simples (ex: chatgradle:1.0), foi necessário criar novas referências que apontem para o namespace correto no registo remoto.

Adotou-se uma estratégia de repositório único, onde todas as imagens do projeto ficam alojadas no mesmo repositório (devops_1252002_1251997), sendo as diferentes aplicações e versões distinguidas exclusivamente através das suas etiquetas (tags).

__1- Autenticação no Registo__

Antes de manipular as imagens, efetuou-se a autenticação no serviço através do terminal:
```
docker login
```
![alt text](imagens/dockerLogin-1.png)



__2- Re-etiquetagem (Tagging)__

Com a sessão iniciada, executaram-se os comandos para associar as imagens locais ao repositório remoto, aplicando uma convenção de nomes consistente:


- Tagging da Versão 1
```
docker tag chatgradle:1.0 inesgiesteira1/devops_1252002_1251997:chat-1.0
```

- Tagging da Versão 2
```
docker tag springapp:2.0 inesgiesteira1/devops_1252002_1251997:springapp-2.0
```

- Tagging da Versão 3
```
docker tag springapp:3.0 inesgiesteira1/devops_1252002_1251997:springapp-3.0
```

Desta forma, todas as versões ficaram prontas para serem enviadas para o mesmo destino, mantendo o projeto organizado.



### 5.2 - Envio das Imagens (Push)
Com as imagens devidamente identificadas e associadas ao repositório do utilizador, procedeu-se ao envio (upload) dos artefactos para o Docker Hub. 

Executaram-se os seguintes comandos para publicar as três versões:

- Push Versão 1
```
docker push inesgiesteira1/devops_1252002_1251997:chat-1.0
```

```
docker push rafaelar/devops_1252002_1251997:springapp-1.0
```

- Push Versão 2
```
docker push inesgiesteira1/devops_1252002_1251997:springapp-2.0
```

```
docker push rafaelar/devops_1252002_1251997:chat-2.0
```

- Push Versão 3
```
docker push inesgiesteira1/devops_1252002_1251997:springapp-3.0
```

```
docker push rafaelar/devops_1252002_1251997:chat-3.0
```

![alt text](imagens/dockerHub3.png)

__Análise do Processo de Upload__

- Reutilização de Camadas (Layer already exists): A maioria das camadas não precisou de ser reenviada. Isto acontece porque a Versão 3 partilha a mesma base (Alpine Linux e JRE) que a Versão 2 (que foi enviada anteriormente). O Docker Hub reconheceu as assinaturas digitais dessas camadas e reutilizou-as.

- Upload Incremental (Pushed): Apenas duas camadas (as duas primeiras linhas) apresentam o estado Pushed. Estas correspondem exatamente às alterações únicas desta versão.

- Eficiência: Este comportamento demonstra a principal vantagem da arquitetura de contentores: atualizações de software consomem largura de banda e armazenamento mínimos, pois apenas o "delta" (o código que mudou) é transmitido, enquanto o sistema operativo base é aproveitado da cache.

# Parte 2
Este documento apresenta a análise, design e implementação da Parte 2 da tarefa CA4. O objetivo consiste em criar um ambiente contentorizado para a aplicação Building REST Services with Spring (versão Gradle), utilizando Docker Compose para orquestrar tanto a aplicação web como um servidor de base de dados H2 independente.

__Arquitetura de Contentores__

A solução utiliza dois serviços definidos no docker-compose.yml:

- db (Base de Dados): Executa o servidor H2 em modo TCP. Isto permite que a aplicação se conecte via rede em vez de usar uma base de dados em memória/embutida dentro da aplicação web.

- web (Aplicação Spring Boot): Contém a aplicação compilada. Depende do serviço db para iniciar.

## 1. Docker-compose (Criação dos containers web e db)

O serviço `db` foi definido para criar o contentor responsável por executar o servidor H2 em modo TCP:

```yaml
db:

  image: oscarfonts/h2
  container_name: db_h2
  ports:
    - "${H2_TCP_PORT}:1521"
  environment:
    H2_OPTIONS: -ifNotExists
  networks:
    - spring_network
  healthcheck:
    test: ["CMD-SHELL", "bash -c 'echo > /dev/tcp/localhost/1521'"]
    interval: 5s
    timeout: 5s
    retries: 5
    start_period: 30s
  volumes:
    - h2_data:/var/lib/h2-data
```
A partir desta configuração, o Docker Compose criou um contentor com o nome `db_h2`, baseado na imagem  oscarfonts/h2, expôs a porta TCP 1521 e associou o contentor à rede `spring_network`. 

O serviço web foi definido para criar o contentor que executa a aplicação Spring Boot:
Com esta secção, o Docker Compose criou o contentor Spring_Boot a partir da imagem springapp-3.0, mapeou a porta interna 8080 para a porta externa configurada em SERVER_PORT e ligou o contentor à rede spring_network. 
A diretiva depends_on com condition: service_healthy garantiu que o contentor da aplicação apenas arrancava depois do serviço db ser considerado saudável.


## 2. Conectividade de Rede e Orquestração de Serviços

Para garantir que a aplicação Spring Boot (`web`) comunica corretamente com a base de dados H2 (`db`) e que a ordem de arranque é respeitada (a aplicação só inicia quando a base de dados está pronta), foram implementadas configurações específicas de rede e verificação de estado (*Health Checks*) no `docker-compose.yml`.

### 2.1. Resolução de Nomes e Conectividade
Os contentores foram configurados para partilhar a mesma rede definida pelo utilizador (`spring_network`). Isto permite a resolução automática de nomes de host (DNS interno do Docker).

**Rede e Conectividade:** Ambos os serviços (web e db) estão declarados na mesma rede personalizada. Ao partilharem esta rede, o serviço web consegue comunicar com a base de dados utilizando apenas o nome do contentor (db_h2), sem necessidade de endereços IP fixos.


**Configuração:** O serviço web utiliza variáveis de ambiente para definir os parâmetros de conexão à base de dados. Isto inclui o URL de acesso (que aponta para o hostname db_h2), bem como as credenciais de autenticação (utilizador e palavra-passe).


### 2.2. Health Check e Ordem de Arranque

No serviço web, a diretiva `depends_on` foi configurada para aguardar explicitamente pela condição service_healthy.

![alt text](imagens/dependsOn.png)

Isto garante que o Spring Boot não tenta iniciar a ligação JDBC antes de o servidor H2 estar efetivamente operacional.

Porém, por defeito, o `depends_on` do Docker Compose apenas espera que o contentor inicie, mas não verifica se a aplicação dentro dele está pronta para aceitar conexões. Para resolver isto, implementou-se um mecanismo de Health Check.

![alt text](imagens/healthcheck.png)

A configuração do health check foi desenhada para garantir que a base de dados tem tempo suficiente para inicializar antes de receber conexões. Abaixo detalham-se os parâmetros utilizados:

__Comando de Teste (test):__ Utiliza-se bash -c 'echo > /dev/tcp/localhost/1521' para tentar abrir uma conexão TCP na porta do H2.
Esta abordagem foi escolhida por ser leve e funcionar em imagens minimalistas que não possuem ferramentas como curl ou ping.

__Frequência e Timeout (interval / timeout):__ O teste é executado a cada 5 segundos, com um tempo limite de resposta também de 5 segundos. Isto garante uma deteção rápida do estado do serviço sem sobrecarregar o sistema.

__Tolerância a Falhas (retries):__ Definido em 5 tentativas. O contentor só é marcado como unhealthy após 5 falhas consecutivas. 

Para verificar o estado, utiliza-se o comando para listar os contentores ativos e verificar o seu estado de saúde:

```
docker ps
```

![alt text](imagens/dockerPSHEALTHCHECK.png)

Posteriormente, executou-se o comando para iniciar os serviços definidos no ficheiro compose:
```
docker compose up
```
![alt text](imagens/dockerComposeHealthCheck.png)

## 3. Configuração do volume para persistência dos dados H2

A persistência dos dados da base de dados foi assegurada pela definição de um volume nomeado e pela sua associação ao serviço `db`.

O volume `h2_data` foi montado no caminho `/var/lib/h2-data` dentro do contentor `db_h2`. 
Esta configuração garantiu que os ficheiros da base de dados H2 eram armazenados fora do sistema de ficheiros efémero do contentor, permitindo preservar o estado da base de dados entre reinícios e recriações do contentor.

## 4. Configuração com Variáveis de Ambiente
Para aumentar a segurança e a flexibilidade da solução, evitou-se o uso de valores "hardcoded" (fixos) no ficheiro docker-compose.yml. Em vez disso, utilizou-se a funcionalidade de substituição de variáveis de ambiente do Docker Compose.

Isto permite configurar portas, credenciais e nomes de base de dados sem alterar o código do manifesto.

### 4.1. Ficheiro .env

Foi criado um ficheiro .env na raiz do projeto para armazenar os valores reais. O Docker Compose lê automaticamente este ficheiro para preencher as variáveis.

![alt text](imagens/ENV.png)


### 4.2. Injeção no Docker Compose
No docker-compose.yml, os valores são referenciados utilizando a sintaxe ${NOME_VARIAVEL}. As principais configurações parametrizadas foram:

__Credenciais da Base de Dados:__ O utilizador, a palavra-passe e o nome da base de dados são injetados diretamente nas variáveis de ambiente do Spring Boot (SPRING_DATASOURCE_...) .

![alt text](imagens/env1.png)

__Mapeamento de Portas:__ As portas expostas no host (SERVER_PORT e H2_TCP_PORT) podem ser alteradas sem modificar a imagem.

![alt text](imagens/env2.png)


Ao executar o comando `docker compose up`, a ferramenta carrega automaticamente as variáveis definidas e instancia os serviços web e db com as configurações consolidadas.

![alt text](imagens/dockercomposeEnvironment.png)

## 5. Docker Hub

De acordo com os requisitos do trabalho, todas as imagens utilizadas na solução devem ser publicadas no Docker Hub . A gestão das imagens foi realizada da seguinte forma:

`Imagem Web (springapp-3.0):` Esta imagem já se encontrava alojada no repositório do grupo no Docker Hub (criada e enviada na etapa anterior). No ficheiro docker-compose.yml, o serviço web foi configurado para fazer o pull direto desta imagem existente: `image: inesgiesteira1/devops_1252002_1251997:springapp-3.0`

`Imagem Base de Dados (h2-db-compose):` Inicialmente, utilizou-se a imagem oficial oscarfonts/h2 localmente. Para cumprir o requisito de alojar a imagem da base de dados no repositório do grupo , foi necessário criar uma nova tag a partir da imagem oficial e enviá-la para o Docker Hub.

Executaram-se os seguintes comandos para "re-etiquetar" a imagem oficial com o nome do repositório do grupo e enviá-la:

```
docker tag oscarfonts/h2 inesgiesteira1/devops_1252002_1251997:h2-db-compose

docker push inesgiesteira1/devops_1252002_1251997:h2-db-compose
```

![alt text](imagens/dockerHubDB.png)

Com este passo, ambas as imagens necessárias para executar o ambiente (web e db) ficaram disponíveis centralmente no Docker Hub.



# Solução Alternativa

A tabela seguinte apresenta algumas das principais alternativas ao Docker, destacando as suas características fundamentais, diferenças arquiteturais e casos de uso mais comuns.

| Ferramenta        | Tipo / Arquitetura        | Daemon | Rootless | Compatibilidade OCI | Principais Diferenças | Casos de Uso Típicos |
|-------------------|---------------------------|--------|----------|---------------------|-----------------------|---------------------|
| **Podman**        | Engine de contentores     | Não    | Sim      | Total               | Arquitetura daemonless, foco em segurança e execução rootless nativa | Ambientes empresariais, sistemas multiutilizador, substituto direto do Docker |
| **Docker**        | Engine de contentores     | Sim    | Parcial  | Total               | Modelo cliente–servidor com daemon central (`dockerd`) | Desenvolvimento local, CI/CD, ampla adoção e ecossistema maduro |
| **containerd**    | Runtime de baixo nível    | Sim    | Não      | Total               | Componente interno do Docker e Kubernetes, não orientado ao utilizador final | Infraestrutura Kubernetes, plataformas cloud |
| **CRI-O**         | Runtime Kubernetes-native | Sim    | Parcial  | Total               | Projetado exclusivamente para Kubernetes, mais leve que Docker | Clusters Kubernetes em produção |
| **LXC / LXD**     | Contentores de sistema    | Sim    | Parcial  | Não                 | Contentores mais próximos de máquinas virtuais, não focado em OCI | Isolamento de sistemas completos |
| **Kata Containers** | Contentores + VMs leves | Sim    | Parcial  | Total               | Usa máquinas virtuais leves para maior isolamento | Ambientes de alta segurança |


# Podman

## Introdução ao Podman
O Podman (Pod Manager) é um motor de contentores *open-source*, desenvolvido pela Red Hat, destinado à criação, gestão e execução de contentores e pods em sistemas Linux. Embora apresente uma grande proximidade funcional com o Docker, o Podman distingue-se de forma clara pela sua arquitetura interna e pela filosofia de segurança que adota.

A comparação ou migração entre Docker e Podman assenta essencialmente em três pilares arquiteturais que caracterizam o Podman: **arquitetura daemonless**, **execução rootless** e **adesão rigorosa aos padrões OCI**.

## Arquitetura Daemonless
A diferença mais marcante entre Docker e Podman reside na ausência de um processo centralizado de fundo (*daemon*).

### Modelo Docker (Cliente–Servidor)
O Docker segue uma arquitetura cliente–servidor, em que a interface de linha de comandos (CLI) comunica com um serviço de fundo denominado `dockerd`. Este daemon é responsável pela gestão de todos os contentores em execução. Consequentemente, uma falha no daemon representa um *single point of failure*, podendo comprometer simultaneamente todos os contentores sob a sua gestão.

### Modelo Podman (Fork/Exec)
O Podman comunica diretamente com o registo de imagens, o sistema de armazenamento e o kernel do Linux, recorrendo a *runtimes* compatíveis com a OCI, como o `runc` ou o `crun`. Cada contentor é iniciado como um processo filho (*child process*) do próprio comando Podman. Esta abordagem elimina o ponto único de falha, reduz a sobrecarga do sistema e torna a execução mais transparente ao nível do sistema operativo.

## Execução Rootless (Segurança)
Por defeito, o daemon do Docker é executado com privilégios de superutilizador (*root*). Isto implica que, caso um contentor seja comprometido e consiga escapar ao seu isolamento (*container breakout*), o atacante poderá obter acesso privilegiado à máquina anfitriã.

O Podman foi concebido desde a sua origem para suportar execução em modo **rootless**. Neste modo, utilizadores sem privilégios administrativos podem criar e executar contentores. Embora o utilizador dentro do contentor possa aparentar ser *root*, no sistema anfitrião os processos são mapeados para um utilizador não privilegiado através de *user namespaces*. Esta abordagem reduz significativamente a superfície de ataque e melhora substancialmente a segurança, sobretudo em ambientes multiutilizador.

## Compatibilidade OCI e “Drop-in Replacement”
O Podman segue de forma estrita as especificações da **Open Container Initiative (OCI)**, garantindo uma elevada interoperabilidade com o ecossistema de contentorização.

- **Imagens**: o Podman consegue descarregar (*pull*) e executar imagens construídas com Docker, e vice-versa.
- **Dockerfiles**: a construção de imagens é realizada a partir de Dockerfiles padrão, sem necessidade de alterações.
- **Interface de comandos**: a CLI do Podman foi desenhada para ser praticamente idêntica à do Docker. Na maioria dos casos, é possível definir um alias (`alias docker=podman`) e reutilizar scripts existentes sem qualquer modificação.

## Composição de Imagens e Camadas (OCI)
A estrutura interna das imagens em Podman baseia-se integralmente na especificação OCI. Ao contrário do Docker, que utiliza o seu próprio daemon para gerir o processo de *build*, o Podman recorre internamente à ferramenta **Buildah**.

Ao analisar o histórico de uma imagem, observa-se a aplicação do conceito de **Union File System (UnionFS)**:

- **Imutabilidade**: cada instrução do Dockerfile (como `RUN` ou `COPY`) gera uma nova camada imutável, que é empilhada sobre as camadas anteriores.
- **Compatibilidade binária**: as camadas produzidas pelo Podman são binariamente compatíveis com as do Docker. Assim, decisões de arquitetura (por exemplo, utilizar uma base Ubuntu em vez de Alpine) terão exatamente o mesmo impacto no tamanho final da imagem, independentemente da ferramenta utilizada. Ineficiências resultam do desenho do Dockerfile — como incluir compiladores numa imagem de produção — e não do motor de contentorização.

## Eficiência e Multi-Stage Builds
A técnica de **Multi-Stage Build** é independente da ferramenta utilizada, constituindo um padrão de boas práticas na construção de imagens. No contexto do Podman, esta abordagem evidencia a capacidade do motor em interpretar e gerir instruções de construção complexas de forma eficiente.

- **Isolamento de contexto**: para o primeiro estágio (*builder*), o Podman cria um contentor temporário onde ocorre a compilação, descartando-o posteriormente.
- **Otimização de artefactos**: no estágio final (*runtime*), é criado um contentor minimalista, para o qual são copiados apenas os binários ou artefactos necessários.
- **Segurança**: ao remover código-fonte, ferramentas de controlo de versões e compiladores da imagem final, reduz-se drasticamente a superfície de ataque. Mesmo em caso de comprometimento em produção, o atacante terá recursos limitados para escalar privilégios ou explorar vulnerabilidades adicionais.

## Monitorização de Recursos (cgroups e Kernel)
A monitorização de recursos no Podman reflete diretamente a sua arquitetura *daemonless*.

- **Docker**: as estatísticas de utilização são recolhidas e reportadas pelo daemon `dockerd`, que atua como intermediário.
- **Podman**: as métricas são obtidas diretamente a partir do kernel do Linux, através de **control groups (cgroups)**.

Os cgroups permitem isolar, limitar e medir o consumo de recursos como CPU, memória e I/O por grupos de processos. Em modo *rootless*, o Podman utiliza **cgroups v2**, delegando a gestão de recursos a utilizadores não privilegiados. Desta forma, a monitorização reflete o consumo real dos processos no sistema operativo, sem a sobrecarga ou abstração de um serviço de fundo.

## Interoperabilidade OCI e Integração com Docker Hub
A distribuição de contentores fundamenta-se na estrita adesão à especificação da Open Container Initiative (OCI). O Podman demonstra essa conformidade ao tratar registos remotos, como o Docker Hub (docker.io), como endpoints padrão, garantindo total interoperabilidade nas seguintes vertentes:

__1. Neutralidade e Estrutura:__ O registo valida apenas a conformidade do manifesto e das camadas OCI, sendo agnóstico à ferramenta de build. Imagens geradas pelo Podman são estruturalmente idênticas às do Docker, permitindo operações de push e pull diretas sem conversão.

__2. Integridade e Eficiência:__ Mecanismos como o cálculo de digests (SHA-256) e a deduplicação de camadas funcionam de forma nativa, assegurando a integridade dos artefactos e a eficiência na transferência de dados.

__Compatibilidade Operacional__ 

Para além da compatibilidade ao nível da imagem, a CLI do Podman funciona como um drop-in replacement do Docker. A manutenção da sintaxe de comandos (build, run, push) e a configuração do alias alias docker=podman possibilitam a reutilização integral dos scripts de automação da primeira fase do projeto. Conclui-se, assim, que o Podman satisfaz plenamente os requisitos de publicação no Docker Hub, mantendo as suas diferenças arquiteturais transparentes para o utilizador e para o ecossistema.

Esta secção satisfaz os requisitos da solução alternativa, apresentando uma ferramenta de gestão de contentores não baseada em Docker (Podman), comparando as suas características com o Docker e demonstrando como pode ser utilizada para resolver os mesmos objetivos da CA4. 
Para além da análise, foram também implementados os builds e execuções equivalentes com Podman, comprovando na prática a compatibilidade ao nível de imagens e processos.


# Parte 1

## 1. Configuração do Ambiente
Ao contrário do Linux, onde o Podman corre nativamente, em ambientes Windows/MacOS o Podman requer uma máquina virtual leve (baseada em QEMU ou WSL2) para executar os contentores Linux.

De forma a executar a inicialização do Podman Machine, foram executados os seguintes comandos para preparar o ambiente de virtualização:

```
podman machine init
podman machine start
```

- `podman machine init`: Este comando cria e configura a máquina virtual Linux necessária para o Podman funcionar.

- `podman machine start`: Inicializa o serviço de virtualização, estabelece a ligação entre o comando podman (o cliente) que executas no Powershell e o serviço que corre dentro dessa VM, e prepara o socket da API para receber instruções (como build, run, etc.).

![alt text](imagens/podmanMachine.png)



## 2. Implementação e Construção de Imagens

Uma das principais vantagens identificadas na utilização do Podman é a sua compatibilidade nativa com a sintaxe de definições de contentores existente. Para esta implementação, foram reutilizados integralmente os Dockerfiles originais da solução base (Docker).

Não foi necessária qualquer refatorização ou alteração nos ficheiros de definição das imagens. O Podman interpretou as instruções de build (FROM, RUN, COPY, etc.) exatamente da mesma forma que o Docker daemon, o que valida a portabilidade da solução entre diferentes runtimes OCI (Open Container Initiative).

### 2.1. Versão 1: Chat Server (Build In-Container)
Não foi necessária qualquer refatorização nem alteração nos ficheiros de definição das imagens. O Podman interpretou as instruções de construção (FROM, RUN, COPY, entre outras) de forma idêntica ao Docker daemon, o que comprova a portabilidade da solução entre diferentes runtimes compatíveis com a norma OCI (Open Container Initiative).

Foram executados os seguintes comandos:
```
podman build -f Dockerfile_chatserver --build-arg GIT_USERNAME=$env:GIT_USERNAME --build-arg GIT_TOKEN=$env:GIT_TOKEN -t podman-chat:1.0 .
```
Este comando instrui o Podman a construir uma nova imagem OCI (Open Container Initiative) com base nas instruções definidas no ficheiro especificado.

__Descrição dos parâmetros:__

- `podman build` : O comando base para construir uma imagem OCI (Open Container Initiative) a partir de um Dockerfile.


- `-f Dockerfile_chatserver`: Especifica explicitamente o ficheiro Dockerfile a utilizar. 

- `--build-arg GIT_USERNAME=$env:GIT_USERNAME`: Define uma variável de ambiente de tempo de construção (build-time variable), cujo valor é obtido a partir das variáveis de ambiente do terminal PowerShell.

- `--build-arg GIT_TOKEN=$env:GIT_TOKEN`: Funciona de forma análoga ao argumento anterior.

- `-t podman-chat:1.0`: Atribui uma tag à imagem gerada, composta por um nome (podman-chat) e uma versão (1.0). 

- `. (ponto final)`: Define o contexto de construção (build context). O ponto indica que o Podman deve utilizar a diretoria atual como contexto, onde se encontra o Dockerfile.

![alt text](imagens/podmanBuildChat.png)

```
podman run -t -p 59001:59001 --name podman-chat-v1 podman-chat:1.0
```
Este comando cria e inicia uma instância de contentor com base na imagem construída no passo anterior.

__Descrição dos parâmetros:__

- `podman run`: Comando utilizado para criar e arrancar um novo contentor a partir de uma imagem existente.

- `-t (TTY)`: Aloca um pseudo-terminal ao contentor. Esta opção é útil para garantir que a saída de logs da aplicação Java é corretamente formatada na consola, bem como para assegurar que o processo principal se mantém ativo em determinados contextos de execução.

- `p 59001:59001`: Define o mapeamento de portos (port mapping), estabelecendo a ligação entre um porto da máquina anfitriã (host) e um porto no interior do contentor.

- `--name podman-chat-v1`: Atribui um nome explícito ao contentor em execução. Na ausência desta opção, o Podman atribui automaticamente um nome aleatório.

- `podman-chat:1.0`: Especifica a imagem utilizada para instanciar o contentor, correspondendo à imagem criada na fase de construção.

![alt text](imagens/podmanRunChatv2.png)


### 2.2. Versão 1: Spring app (Build In-Container)

Tal como no caso do Chat Server, não foi necessária qualquer refatorização nem alteração na definição da imagem para executar a aplicação **Building REST services with Spring** com Podman. O Podman interpretou as instruções do ficheiro `Dockerfile_springapp` (FROM, RUN, ARG, ENV, WORKDIR, EXPOSE, CMD, entre outras) de forma equivalente ao motor Docker, evidenciando a portabilidade da solução entre runtimes compatíveis com a norma OCI (Open Container Initiative).

Foram executados os seguintes comandos:

```bash
podman build -f Dockerfile_springapp --build-arg GIT_USERNAME=$env:GIT_USERNAME --build-arg GIT_TOKEN=$env:GIT_TOKEN -t podman-spring:1.0 .
```
Este comando instruiu o Podman a construir uma nova imagem OCI com base nas instruções definidas no `Dockerfile_springapp`.

__Descrição dos parâmetros:__

- `podman build`: comando base para construir uma imagem compatível com OCI a partir de um Dockerfile.  
- `-f Dockerfile_springapp`: especifica explicitamente o ficheiro de configuração (Dockerfile) a utilizar. Esta opção é necessária porque o ficheiro não tem o nome padrão (`Dockerfile`).  
- `--build-arg GIT_USERNAME=$env:GIT_USERNAME`: define uma variável de tempo de construção (*build-time*) cujo valor é obtido a partir das variáveis de ambiente do terminal (PowerShell), permitindo injetar o utilizador do GitHub sem o escrever diretamente no ficheiro.  
- `--build-arg GIT_TOKEN=$env:GIT_TOKEN`: funciona de forma análoga ao argumento anterior, fornecendo o token de acesso ao repositório privado.  
- `-t podman-spring:1.0`: atribui uma *tag* à imagem gerada, composta pelo nome `podman-spring` e pela versão `1.0`, facilitando a sua identificação em comandos posteriores.  
- `. (ponto final)`: define o contexto de construção. Indica ao Podman que deve utilizar a diretoria atual como contexto de build, onde se encontram o `Dockerfile_springapp` e o resto dos ficheiros necessários.

```bash
podman run -t -p 8080:8080 --name podman-spring-v1 podman-spring:1.0
```

Este comando criou e iniciou uma instância de contentor com base na imagem construída no passo anterior, executando a aplicação Spring Boot dentro de um ambiente isolado.

__Descrição dos parâmetros:__

- `podman run`: comando utilizado para criar e arrancar um novo contentor a partir de uma imagem existente.  
- `-t` (TTY): alocou um pseudo‑terminal ao contentor. Esta opção é útil para visualizar de forma adequada os logs de arranque da aplicação Spring Boot na consola e, em alguns contextos, para manter o processo principal ligado ao terminal.  
- `-p 8080:8080`: definiu o mapeamento de portos, ligando a porta 8080 da máquina anfitriã à porta 8080 exposta dentro do contentor, permitindo aceder à API da aplicação em `http://localhost:8080`.  
- `--name podman-spring-v1`: atribuiu um nome explícito ao contentor. Na ausência desta opção, o Podman geraria um nome aleatório, menos prático para operações de gestão (parar, iniciar, remover).  
- `podman-spring:1.0`: especificou a imagem utilizada para instanciar o contentor, correspondendo à imagem criada na fase de construção.

### 2.3. Versão 2: Chat App (Build no Host)

Nesta versão, o artefacto `.jar` da aplicação de Chat foi previamente compilado na máquina local (host). O Dockerfile `Dockerfile_chatgradle`, mantido inalterado relativamente à versão utilizada com Docker, instruiu o Podman a copiar o ficheiro já compilado para a imagem base. Tal como na Spring app, a imagem passou a servir apenas como ambiente de execução, sem incluir ferramentas de desenvolvimento.

```bash
podman build --no-cache -f Dockerfile_chatgradle -t podman-chat:2.0 .

```
Este comando construiu a imagem do contentor ignorando qualquer camada previamente armazenada em cache, assegurando que o ficheiro `.jar` copiado (`basic_demo-0.1.0.jar`) correspondeu à versão mais recente gerada no host.

```bash
podman run -t -p 59001:59001 --name podman-chat-v2 podman-chat:2.0
```
Este comando criou e iniciou um contentor a partir da imagem construída, mapeando o porto 59001 da máquina anfitriã para o porto 59001 no interior do contentor, permitindo o acesso ao servidor de chat a partir do host através de localhost:59001.


### 2.4. Versão 2: Spring Boot App (Build no Host)

Nesta versão, o artefacto .jar foi previamente compilado na máquina local (host). O Dockerfile, mantido inalterado relativamente à versão utilizada com Docker, instrui o Podman a copiar o ficheiro já compilado para a imagem base. Para garantir que a versão mais recente do artefacto é efetivamente incorporada na imagem, foi utilizada a flag `--no-cache`, forçando a execução de todas as etapas do processo de build.

```
podman build --no-cache -f Dockerfile_springboot -t podman-spring:2.0 .
```

Este comando constrói a imagem do contentor ignorando qualquer camada previamente armazenada em cache, assegurando que o ficheiro .jar copiado corresponde à versão mais recente gerada no host.

![alt text](imagens/PodmanBuildSpringV2.png)

```
podman run -t -p 8080:8080 --name podman-spring-v2 podman-spring:2.0
```

Este comando cria e inicia um contentor a partir da imagem construída, mapeando o porto 8080 da máquina anfitriã para o porto 8080 no interior do contentor, permitindo o acesso à aplicação Spring Boot a partir do host.

![alt text](imagens/PodmanRunSpringV2.png)


## 3. Análise de Camadas (History)

Para verificar a integridade e a conformidade da estrutura das imagens geradas pelo Podman face ao comportamento esperado, recorreu-se ao comando `history`. Este comando permitiu confirmar que as camadas definidas no Dockerfile foram efetivamente criadas e organizadas corretamente, validando a correspondência entre as instruções de build e a estrutura final da imagem.

### 3.1 Versão 1: Chat Server

Para compreender o impacto da estratégia "Build In-Container" no tamanho final da imagem, executou-se o comando de histórico na imagem gerada (podman-chat:1.0).

Comando executado:
```
podman history podman-chat:1.0
```

![alt text](imagens/PodmanHistoryChatV1.png)



A análise detalhada do histórico da imagem permite identificar claramente as principais fontes de consumo de espaço em disco, bem como compreender o impacto de cada instrução do Dockerfile na dimensão final da imagem.

__Output:__

__1- Camada de Dependências de Desenvolvimento (~706 MB)__

**Comando:**
`RUN apt-get update && apt-get install ...`

**Análise:**
Esta é a camada mais pesada da imagem, representando mais de 700 MB. O seu tamanho resulta da instalação do JDK completo, que inclui não só o ambiente de execução Java (JRE), mas também o compilador `javac`, ferramentas de depuração e bibliotecas de desenvolvimento. Adicionalmente, são instalados o Git e várias dependências do sistema operativo associadas. Em contexto de produção, estes componentes são desnecessários, mas permanecem incluídos na imagem final.

__2- Camada de Compilação e Cache (~167 MB)__

**Comando:**
`RUN ... ./gradlew build` (visível nas camadas intermédias)

**Análise:**
Esta camada contém não apenas o artefacto final compilado (`.jar`), mas também todos os ficheiros temporários gerados pelo Gradle, bem como as dependências descarregadas para a cache interna (`~/.gradle`). Como estas informações não são removidas após o processo de build, acabam por persistir na imagem final, apesar de serem necessárias apenas durante a fase de compilação.

__3- Camada de Código Fonte (~119 MB)__

**Comando:**
`git clone ...`

**Análise:**
A clonagem do repositório adiciona cerca de 119 MB à imagem, incluindo todo o código-fonte (`.java`) e o histórico completo de versões armazenado no diretório oculto `.git`. Para a execução da aplicação, apenas o bytecode compilado é necessário, tornando esta camada redundante e potencialmente problemática do ponto de vista de segurança.

__4- Imagem Base (~80,4 MB)__

**Comando:**
`ADD file:...` (camada da imagem Ubuntu)

**Análise:**
A utilização da imagem base `ubuntu:22.04` contribui com cerca de 80 MB. Embora não seja o principal fator de crescimento, trata-se de uma base significativamente mais pesada do que alternativas minimalistas, como o Alpine Linux, cujo tamanho ronda os 5 MB.


### 3.2. Versão 1: Spring boot

Utilizou-se o seguinte comando para obter o histórico da imagem `podman_spring:1.0`:

```
podman history podman-spring:1.0
```

![podman_history_spring1](imagens/podman_history_spring_v1.png)

A análise detalhada do histórico da imagem `podman-spring:1.0` permite identificar claramente as principais fontes de consumo de espaço em disco, bem como compreender o impacto de cada instrução do Dockerfile na dimensão final da imagem.

__Output:__

__1- Camada de Dependências de Desenvolvimento (~706 MB)__  

**Comando:**  
`RUN apt-get update && apt-get install ...`  

Esta camada agrupa a instalação de todo o conjunto de ferramentas de desenvolvimento: JDK completo, Git e pacotes adicionais do sistema.  
O JDK inclui o compilador `javac`, ferramentas de análise e depuração, bem como bibliotecas que só são necessárias em fase de build, o que explica o volume próximo dos **706 MB**.  
Embora esta camada seja indispensável para compilar o projeto dentro do contentor, torna‑se excessiva para um cenário puramente de runtime, inflacionando o tamanho final da imagem.

__2- Camada de Compilação e Cache (~121 MB)__  

**Comando:**  
`RUN ./gradlew build`  

Aqui ficam registados tanto o artefacto `app-0.1.0.jar` como todos os ficheiros temporários produzidos pelo Gradle e a cache de dependências (`~/.gradle`).  
Como estes dados não são removidos após o build, a camada acumula cerca de **121 MB**, mesmo que, em produção, apenas o JAR seja realmente necessário.  
Na prática, isto significa que o processo de compilação deixa “pegada” permanente na imagem, contribuindo de forma relevante para o seu tamanho.

__3- Camada de Código Fonte (~6,14 kB + conteúdo clonado)__  

**Comando:**  
`RUN git clone ...`  

A camada associada à clonagem do repositório introduz o código‑fonte e o diretório `.git` na imagem.  
O valor apresentado no histórico é pequeno (alguns kB), mas o conteúdo efetivo inclui todos os ficheiros de código, recursos e histórico de versões, aumentando de forma


### 3.3. Versão 2: Chat Server

Mais uma vez, foi avaliado o histórico da imagem:

```
podman history podman-chatgradle:2.0
```

![alt text](imagens/podman_history_chatgradlev2.png)

A análise detalhada do histórico da imagem `podman-chatgradle:2.0` permite identificar claramente as principais fontes de consumo de espaço em disco, bem como compreender o impacto de cada instrução do Dockerfile na dimensão final da imagem.

__Output:__

__1- Camada de Dependências de Runtime (JRE + Alpine)__  

As camadas mais antigas do histórico correspondem à imagem base `eclipse-temurin:17-jre-alpine`.  
Nesta zona concentram‑se as instruções responsáveis por:

- Descompactar o *root filesystem* do Alpine (camada `ADD alpine-minirootfs-...`, ~8,6 MB).  
- Instalar e configurar o Java Runtime Environment (camadas `RUN ... set -eux; ARCH=...; apk add ...`, com tamanhos na ordem das dezenas a centenas de MB).  

Em conjunto, estas camadas fornecem o ambiente de execução Java completo sobre Alpine Linux. São a principal componente estrutural da imagem, mas ainda assim bastante mais leves do que uma imagem equivalente baseada em Ubuntu com JDK completo.

__2- Camada de Aplicação (COPY do JAR ~1,88 MB)__  

**Comando:**  
`COPY file:f0034f20cf74bf... /app/app.jar`  

Esta camada, com cerca de **1,88 MB**, introduz na imagem o artefacto da aplicação de Chat (`basic_demo-0.1.0.jar`, copiado como `app.jar`).  
Como o build é realizado previamente no host, esta camada contém apenas o JAR final, sem caches do Gradle, sem diretórios `.gradle` nem código‑fonte. Isso contribui para que a parte específica da aplicação tenha um impacto mínimo no tamanho total da imagem.

__3- Camadas de Configuração (WORKDIR, EXPOSE, CMD)__  

**Comandos:**  
- `WORKDIR /app`  
- `EXPOSE 59001`  
- `CMD ["java", "-cp", "app.jar", "basic_demo.ChatServerApp", "59001"]`  

Estas instruções surgem nas entradas mais recentes do histórico com tamanho **0B**, uma vez que não adicionam ficheiros à imagem, apenas metadados e configuração (diretório de trabalho, porta documentada e comando de arranque).  
Apesar de não influenciarem a dimensão da imagem, são fundamentais para que o contentor arranque diretamente o servidor de chat na porta correta, com o *classpath* adequado.

__4- Imagem Base (eclipse-temurin:17-jre-alpine)__  

**Comando:**  
`FROM docker.io/library/eclipse-temurin:17-jre-alpine`  

A imagem base agrega todas as camadas ligadas ao sistema operativo Alpine e ao JRE da Temurin.  
Embora represente a fatia principal do tamanho total da imagem, continua a ser substancialmente mais leve do que alternativas baseadas em distribuições completas como Ubuntu. Em conjunto com o facto de a camada de aplicação ter apenas ~1,88 MB, isto resulta numa imagem final otimizada para produção, contendo apenas o runtime Java e o JAR da aplicação, sem tooling de compilação nem código desnecessário.


### 3.4. Versão 2: Spring boot
Para validar a eficiência desta abordagem, analisou-se a composição da imagem através do comando de histórico.
```
podman history podman-spring:2.0
```

![alt text](imagens/PodmanHistorySpringV2.png)

__Output:__

__1- Camada de Aplicação (~59.5 MB):__

Identifica-se claramente a camada criada pelo comando COPY, que ocupa 59.5 MB.

Ao contrário da Versão 1, esta camada contém exclusivamente o binário final da aplicação (.jar). Não existem vestígios de código-fonte, histórico do Git ou caches do Gradle, o que confirma a eficácia da separação entre as fases de build e de runtime

__2- Camada de Runtime Java (~140 MB):__

A imagem base eclipse-temurin introduz o ambiente de execução Java necessário à aplicação.

Embora esta camada apresente ainda um peso considerável (cerca de 140 MB), corresponde estritamente ao runtime exigido para a execução da aplicação, sem incluir compiladores ou ferramentas de desenvolvimento, representando uma melhoria significativa face à utilização do JDK completo.

__3- Sistema Operativo Minimalista:__

As camadas de base associadas ao Alpine Linux, visíveis no fundo do histórico, apresentam um impacto residual no tamanho final da imagem, totalizando menos de 10 MB. Este valor contrasta de forma expressiva com os cerca de 80 MB introduzidos pela base ubuntu:22.04 na versão anterior.

## 4. Implementação Multi-Stage Build (Versão 3)

A terceira versão implementa a estratégia de Multi-stage Build. Esta abordagem combina a autonomia da Versão 1 (o contentor compila o seu próprio código) com a eficiência da Versão 2 (a imagem final é pequena), resolvendo o dilema apresentado na secção anterior.

O Dockerfile foi estruturado em dois estágios distintos, identificados claramente nos logs de execução do Podman:

- Estágio 1 (Builder): Utiliza uma imagem "pesada" (ubuntu:22.04) com todas as ferramentas de desenvolvimento para clonar o repositório e compilar o código fonte.

- Estágio 2 (Runtime): Utiliza uma imagem "leve" (eclipse-temurin:jre-alpine) onde apenas se copia o .jar gerado no estágio anterior, descartando todo o resto.

### 4.1. Chat Server
Para a versão multi‑stage do Chat, foi novamente necessário disponibilizar as credenciais de acesso ao Git, uma vez que a clonagem do repositório é efetuada dentro do primeiro estágio (builder) da imagem.

```
podman build -f Dockerfile_multistage_chatgradle --build-arg GIT_USERNAME=$env:GIT_USERNAME --build-arg GIT_TOKEN=$env:GIT_TOKEN -t podman-chatgradle:3.0 .
```

![build_multistage](imagens/podman_chatgradle_build_v3.png)


Apesar de o processo de build ser relativamente pesado e demorado, devido à instalação do JDK, do Git e das restantes ferramentas de compilação no estágio de construção, todas essas camadas ficam confinadas ao builder e não transitam para a imagem final.

![build_multistage](imagens/podman_chatgradle_build_v3_2.png)

No final da compilação, a imagem intermédia usada para compilar o código é descartada e é preservada apenas a imagem do segundo estágio, que contém unicamente o JRE e o ficheiro .jar da aplicação de Chat. Como resultado, obtém‑se uma imagem final bastante compacta, com uma dimensão próxima da verificada na versão baseada em artefacto pré‑compilado.

Concluída a construção multi‑stage, procedeu‑se à execução do contentor para confirmar que o artefacto produzido foi corretamente copiado para a imagem final e que o ambiente de runtime é capaz de iniciar o servidor de Chat sem dependências adicionais:

```
podman run -p 59001:59001 --name podman-chat-v3 podman-chat:3.0
```
![podman_run_multistage](imagens/podman_chatgradle_run_v3_2.png)

Este comando expôs o servidor na porta 59001 do host, permitindo validar o funcionamento da aplicação a partir de um cliente externo.

### 4.2. Spring app

Para construir esta versão, foi necessário passar novamente as credenciais do Git, uma vez que a clonagem ocorre dentro do primeiro estágio do contentor.

```
podman build -f Dockerfile_multistage_springapp --build-arg GIT_USERNAME=$env:GIT_USERNAME --build-arg GIT_TOKEN=$env:GIT_TOKEN -t podman-spring:3.0 .
```

![alt text](imagens/PodmanBuildSpringV3.png)

Embora este processo de *build* seja inerentemente pesado e demorado, devido à instalação de múltiplas dependências, todas as camadas visíveis nesta imagem (do passo 1 ao 18) pertencem exclusivamente ao estágio **builder**. No final do processo, o Podman descarta esta imagem intermédia e preserva apenas a imagem resultante do segundo estágio, que contém unicamente o artefacto final (`.jar`). Como consequência, obtém-se uma imagem final significativamente mais reduzida, com dimensões comparáveis às observadas na **Versão 2**.

Após a conclusão bem-sucedida do processo de multi-stage build, procedeu-se à execução do contentor para validar se o artefacto gerado (.jar) foi corretamente transportado para a imagem final e se o ambiente de execução (JRE Alpine) é funcional.

```
podman run -p 8080:8080 --name podman-spring-v3 podman-spring:3.0
```

![alt text](imagens/PodmanRunSpringV3.png)

A Versão 3 representa a solução ideal para este cenário. O processo de compilação foi completamente isolado dentro do ecossistema de contentores, como na V1, ao mesmo tempo que a imagem final se mantém leve, segura e otimizada, tal como na V2. Esta abordagem evidencia plenamente o poder dos Multi-stage Builds no Podman.

## 5 - Monitorização de Recursos em Tempo Real
Para validar a performance da solução otimizada (Versão 3), utilizou-se o comando podman stats. Esta ferramenta permite visualizar um stream contínuo de métricas de telemetria do contentor (CPU, Memória, Rede e Disco).
```
podman stats
```

### 5.1. Chat Server

![podman_chat_stats](imagens/podman_stats_chatgradlev3.png)

A partir dos resultados de `podman stats` relativos ao contentor `podman-chatgradle-v3` (versão multi‑stage), foi possível traçar o perfil de consumo da aplicação de chat:

__CPU Atual vs. CPU Médio__  

Observa‑se uma discrepância entre o CPU % atual (**0,22%**) e o AVG CPU % (**4,53%**).  
O valor atual indica que o contentor está praticamente em *idle*, consumindo uma fração mínima do processador neste instante, enquanto a média reflete a carga associada às fases iniciais de arranque da JVM e estabilização do servidor.

__Eficiência de Memória__  

O contentor utiliza **49,38 MB** de RAM, representando apenas **0,60%** do limite disponível de 8,174 GB.  
Este valor demonstra que a imagem final gerada pelo multi‑stage build, baseada num JRE leve, tem uma pegada de memória reduzida, permitindo executar múltiplas instâncias do serviço no mesmo host sem sobrecarga significativa.

__Atividade de I/O de Disco (Block I/O)__  

Registou‑se um total de **41,01 MB** de leitura e **40,96 kB** de escrita em disco.  
Este padrão indica que a aplicação realizou principalmente leituras iniciais de ficheiros (carregamento do JAR e bibliotecas), mantendo a escrita em níveis residuais, sobretudo associados a logs e ficheiros temporários.

__Estabilidade de Threads (PIDs)__  

O número de PIDs estabilizou em **20**, sugerindo que o servidor de chat criou apenas o conjunto necessário de threads e processos auxiliares.  
A ausência de crescimento contínuo neste valor indica que não há processos “zombie” ou descontrolados, evidenciando uma gestão estável dos recursos por parte da JVM.

### 5.2 Spring app

![](imagens/podmanStats.png)

A partir dos logs de execução do contentor podman-spring-v3, foi possível traçar o perfil de consumo da aplicação Spring Boot:

__CPU Atual vs. CPU Médio__ 

Observa-se uma discrepância significativa entre o CPU % atual (0,38%) e o AVG CPU % (80,66%).
O valor atual indica que o contentor está praticamente em idle, consumindo menos de 1% do processador neste instante.

A média elevada revela que os primeiros segundos de execução foram intensivos, devido ao arranque da JVM e à inicialização do contexto do Spring Boot, “puxando” a média para cima.

__Eficiência de Memória__

O contentor utiliza 230,1 MB de RAM, representando apenas 5,69% do limite disponível de 4 GB. Isto demonstra que a imagem baseada em Alpine é leve, permitindo a execução de múltiplas réplicas do serviço no mesmo host sem sobrecarregar a memória.

__Estabilidade de Threads (PIDs)__

O número fixo de 45 PIDs indica que a aplicação estabilizou corretamente as suas threads de execução — incluindo Tomcat, gestão de memória e base de dados H2 — e não apresenta processos “zombie” ou descontrolados.

__I/O de Disco (Block I/O)__

O valor de 94,21 kB de escrita acumulada corresponde à criação inicial de ficheiros de log e arquivos temporários da base de dados. Não se observa atividade contínua de escrita intensiva, indicando um padrão de I/O controlado e eficiente.


## 6. Docker Hub

A etapa final do ciclo de vida dos contentores consiste na distribuição das imagens. Sendo o Podman compatível com a especificação OCI (Open Container Initiative), este consegue interagir nativamente com registos externos, como o Docker Hub.

### 6.1. Autenticação

Antes de enviar as imagens, foi necessário autenticar o cliente Podman junto do registo público.

![alt text](imagens/podmanLogin.png)

### 6.2 Tagging e Push
O processo de publicação de cada versão da imagem envolveu dois passos principais:

- __Tag:__ Criar um alias da imagem local que inclua o caminho completo do repositório remoto, facilitando a identificação e organização das versões.

- __Push:__ Enviar as camadas da imagem para o repositório na cloud, tornando a imagem disponível para outros ambientes ou utilizadores.

__Versão 1:__

Chat

```
podman tag podman-chat:1.0 docker.io/inesgiesteira1/devops_1252002_1251997:podman-chat-1.0

podman push docker.io/inesgiesteira1/devops_1252002_1251997:podman-chat-1.0
```
Springapp

```
podman tag podman-springapp:1.0 docker.io/rafaelar/devops_1252002_1251997:podman-springapp-1.0

podman push docker.io/rafaelar/devops_1252002_1251997:podman-springapp-1.0
```

__Versão 2:__

Chat:

```
podman tag podman-chat:2.0 docker.io/rafaelar/devops_1252002_1251997:podman-chat-2.0

podman push docker.io/rafaelar/devops_1252002_1251997:podman-chat-2.0
```

Springapp:

```
podman tag podman-spring:2.0 docker.io/inesgiesteira1/devops_1252002_1251997:podman-spring-2.0

podman push docker.io/inesgiesteira1/devops_1252002_1251997:podman-spring-2.0
```


__Versão 3:__

Chat:
```
podman tag podman-chat:3.0 docker.io/rafaelar/devops_1252002_1251997:podman-chat-3.0

podman push docker.io/rafaelar/devops_1252002_1251997:podman-chat-3.0
```

Springapp:

```
podman tag podman-spring:3.0 docker.io/inesgiesteira1/devops_1252002_1251997:podman-spring-3.0

podman push docker.io/inesgiesteira1/devops_1252002_1251997:podman-spring-3.0
```


Após a execução destes comandos, as três versões das imagens de ambas as aplicações ficaram disponíveis no repositório público, permitindo o seu descarregamento (pull) em qualquer máquina com um runtime OCI compatível.

---

No final da Parte 1 foi criada a tag Git `ca4-part1`, assinalando o estado do repositório após a conclusão dos requisitos desta fase.


# Parte 2

Para orquestrar os contentores (serviços web e db) de forma análoga ao Docker Compose, utilizamos a ferramenta podman-compose. Esta ferramenta baseada em Python atua como um intermediário, permitindo utilizar as especificações padrão do ficheiro docker-compose.yml existente, mas executando as ações através de comandos Podman em vez de Docker.

## 1. Pré-requisitos

Antes de configurar a orquestração, o sistema anfitrião deve ter:

- Podman Engine instalado e em execução (o motor que corre os contentores).

- Python 3 instalado (necessário para gerir o pacote de compose).

## 2. Instalação do Podman Compose

Visto que o podman-compose é um script Python, utilizamos o gestor de pacotes pip para a instalação manual. Esta abordagem é universal e funciona mesmo quando gestores como o winget não estão disponíveis.

Passos para instalação:

- Abrir o terminal (PowerShell ou Command Prompt).

- Executar o seguinte comando para instalar o pacote podman-compose através do Python:

```
python -m pip install podman-compose
```

## 3. Execução e Validação da Solução Alternativa

Nesta implementação, tiramos partido da compatibilidade do podman-compose com as especificações da OCI. Por conseguinte, utilizamos exatamente o mesmo ficheiro `docker-compose.yml` definido na solução principal (Parte 2 com Docker).

Visto que a definição dos serviços (web e db), redes, volumes e variáveis de ambiente já foi explicada detalhadamente na secção anterior deste relatório, não iremos repetir a análise técnica desses componentes. O foco desta secção é demonstrar a capacidade da ferramenta alternativa em orquestrar a infraestrutura já existente.

## 4. Orquestração de Serviços com Podman Compose

Conforme demonstrado na evidência do ficheiro de configuração (compose.yaml), foi possível reutilizar a definição de serviços criada originalmente para Docker sem qualquer alteração sintática.

Mantivemos a definição dos serviços web (Spring Boot) e db (H2 Database).

As portas (8080:8080 e 8083:8083), as redes (spring_network) e as variáveis de ambiente foram interpretadas corretamente pelo Podman.

![alt text](imagens/podmancompose1.png)

A orquestração foi iniciada através do comando:

```
python -m podman_compose up --build
```

A análise dos logs de saída confirma o sucesso da implementação alternativa:

__1. Arranque da Base de Dados:__ O serviço db iniciou corretamente o servidor TCP no IP interno 10.89.0.3 (atribuído pela rede CNI do Podman), ficando pronto para aceitar conexões.

__2. Arranque da Aplicação Web:__ O log apresenta o banner característico do "Spring", indicando que o contentor web (baseado na imagem inesgiesteira1/...) foi instanciado e o contexto do Spring Boot (v4.0.0) foi carregado com sucesso.

![alt text](imagens/PODMANBUILD1.png)

## 5. Conectividade de rede

Enquanto que com o Docker, as redes de aplicação são geridas por um daemon central (dockerd), que cria bridges virtuais, é responsável pela atribuição dos IPs e fornece um DNS interno para a resolução de nomes de contentores dentro de cada rede, com o Podman não existe daemon central, pelo que a rede é tipicamente gerida pela rede CNI, e cada contentor é ligado a uma rede CNI, recebendo IP e DNS através desta camada.

As definições no docker-compose.yml (por exemplo, a rede `spring_network` e os serviços web e db_h2) comportam‑se de da mesma forma em ambos os casos, mas por caminhos diferentes:  
- No Docker, o compose fala com o daemon para criar a rede e os endpoints.  
- No Podman, o podman‑compose traduz estas definições através das ferramentas CNI, que criam a bridge e atribuem IPs.

Na prática, continuamos a utilizar o hostname "db_h2" a partir do serviço web tanto em Docker como em Podman, mas:  
- No Docker, o IP vem da própria ferramenta.  
- No Podman, este vem da infraestrutura CNI configurada no host.

### 5.1 Health Check e Ordem de Arranque

Na solução original com Docker Compose, o serviço db inclui um healthcheck explícito que testa a porta TCP do H2 (`echo > /dev/tcp/localhost/1521`) em intervalos regulares e configurados como já explicado, para dar tempo à base de dados para arrancar antes de ser considerada saudável.  
O `depends_on` do serviço web, combinada com `condition: service_healthy`, garante que a aplicação Spring Boot só tenta abrir a ligação JDBC depois de a base de dados estar a postos, evitando falhas de arranque por “connection refused”. 

![alt text](imagens/healthcheck_podman.png)

Alternativamente, o podman-compose reutiliza exatamente o mesmo ficheiro `docker-compose.yml`, incluindo a definição de healthcheck do serviço da base de dados, mas, mais uma vez, a execução deste teste é delegada para o CNI em vez do daemon no caso do Docker. 
Na perspetiva da aplicação, o comportamento é idêntico: o serviço web mantém-se em espera até o serviço db ficar saudável antes de iniciar, o que demonstra que a semântica de health checks e de dependência é preservada mesmo quando se troca o Docker Engine por Podman como runtime de contentores. 

![podman healthy](imagens/podman_healthy.png)


## 6. Configuração com Variáveis de Ambiente

Ao utilizarmos o Podman, verificamos que o comportamento relativo à declaração e injeção das variáveis de ambiente é, uma vez mais, o mesmo que o que se encontra no Docker. 
Contudo, como não há daemon, a ferramenta constrói explicitamente a linha de comando de cada contentor com os `--env` adequados ou com o ficheiro de ambiente correspondente (no caso de ser utilizado um ficheiro `.env`).

O resultado é idêntico para a aplicação (por exemplo, as variáveis `SPRING_DATASOURCE_URL`, `SPRING_DATASOURCE_USERNAME` e `SPRING_DATASOURCE_PASSWORD` aparecem iguais dentro do contentor, quer corra em Docker quer em Podman), mas, no fundo, a origem é diferente:  
- No caso do Docker, é o serviço central que injeta as variáveis.  
- Já no Podman, a invocação de contentor já inclui diretamente o conjunto de variáveis resolvidas.

Esta diferença torna o Podman mais alinhado com o modelo daemonless e rootless, enquanto o Docker se baseia num único serviço que gere o ambiente e rede para todos os contentores.


## 7. Verificação da Persistência de Dados (Volumes)

Para cumprir o requisito de manter os dados da base de dados salvaguardados fora do sistema de ficheiros do contentor (garantindo que sobrevivem a reinícios), utilizámos a gestão de volumes do Podman.

![alt text](imagens/dockerCOMPOSE2.png)

![alt text](imagens/PODMANcompose2.png)

Conforme visível na definição do serviço db no ficheiro compose.yaml, foi declarado um volume nomeado (h2_data) mapeado para a diretoria interna /data do contentor H2. O Podman encarrega-se de gerir este armazenamento no host.

Para validar que o mecanismo está a funcionar corretamente no Podman, realizámos o seguinte fluxo de teste:

__1. Inserção de Dados:__ Com os contentores em execução, utilizámos o Postman para efetuar um pedido POST à API, criando um novo funcionário ("John Smith") na base de dados.

![alt text](imagens/podmanBuild2vol.png)

![alt text](imagens/postmanPEDIDOPODMAN.png)

__2.Ciclo de Reinício:__ Simulámos o reinício do ambiente (parando e arrancando novamente os contentores com podman-compose), o que limparia quaisquer dados em memória.

__3. Verificação de Integridade:__ Após o reinício, acedeu-se ao endpoint http://localhost:8080/employees para listar todos os registos. Tal como demonstrado na evidência, a resposta JSON incluiu os dados criados anteriormente, provando que o volume manteve a informação intacta entre execuções.


![alt text](imagens/persistenciaDADOSPODMAN.png)

## 8. Docker Hub

Mais uma vez, tal como anteriormente, a imagem criada a partir da imagem original oscarfonts/h2 foi etiquetada e enviada para o Docker Hub:

```
podman tag oscarfonts/h2 rafaelar/devops_1252002_1251997:podman-h2-db-compose

podman push docker.io/rafaelar/devops_1252002_1251997:podman-h2-db-compose
```
---

Após concluir a Parte 2, foi criada a tag Git `CA4-1.3.0-Podman_parte2`, correspondendo à versão final com Docker Compose e a configuração completa dos serviços `web` e `db` implementados na ferramenta alternativa.


# Autoavaliação

No contexto do desenvolvimento deste trabalho, consideramos que ambos os elementos contribuíram de forma semelhante, razão pela qual a nossa autoavaliação é de 50% para cada elemento.