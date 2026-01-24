# CA4 - Docker

Introdução ao DOCKER

## Parte 1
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

- --name chatgradleV1: Atribui um nome humanamente legível ao contentor. Isto facilita a gestão futura (ex: para parar ou remover o contentor usando docker stop chatgradleV1 em vez do ID aleatório).

- -p 59001:59001: Mapeia a porta 59001 do host para a porta 59001 do contentor, permitindo o acesso externo à aplicação Java em execução no container.

- chatgradle:1.0: Identifica qual a imagem base que deve ser utilizada para iniciar este contentor.

Após o chat server estar a funcionar, o cliente foi acedido através de outra janela no powershell


  ![dockerfilechat](imagens/dockerRun1.0.png)

  ![dockerfilechat](imagens/chatServerPowershell.png)

  ![dockerfilechat](imagens/chatServer.png)

### 1.2 - Versão 1 (Spring app)

### 1.3 - Versão 2 (Chat Server)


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



__2- Retiquetagem (Tagging)__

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

- Push Versão 2
```
docker push inesgiesteira1/devops_1252002_1251997:springapp-2.0
```

- Push Versão 3
```
docker push inesgiesteira1/devops_1252002_1251997:springapp-3.0
```

![alt text](imagens/dockerHub3.png)

__Análise do Processo de Upload__

- Reutilização de Camadas (Layer already exists): A maioria das camadas não precisou de ser reenviada. Isto acontece porque a Versão 3 partilha a mesma base (Alpine Linux e JRE) que a Versão 2 (que foi enviada anteriormente). O Docker Hub reconheceu as assinaturas digitais dessas camadas e reutilizou-as.

- Upload Incremental (Pushed): Apenas duas camadas (as duas primeiras linhas) apresentam o estado Pushed. Estas correspondem exatamente às alterações únicas desta versão.

- Eficiência: Este comportamento demonstra a principal vantagem da arquitetura de contentores: atualizações de software consomem largura de banda e armazenamento mínimos, pois apenas o "delta" (o código que mudou) é transmitido, enquanto o sistema operativo base é aproveitado da cache.

# INSERIR IMAGEM DO DOCKERHUB COM TODAS AS IMAGENS UPLOADED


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

## Distribuição e Interoperabilidade (Registry)
A publicação de imagens em registos remotos, como o Docker Hub, demonstra na prática a interoperabilidade garantida pelo padrão OCI.

- **Agnosticismo do registo**: um registo de contentores é indiferente à ferramenta utilizada para gerar a imagem. A única validação realizada incide sobre a conformidade do manifesto e das camadas com a especificação OCI.
- **Integridade e assinatura**: durante o processo de *push*, o Podman calcula o *digest* (hash SHA-256) do conteúdo. O facto de esta imagem ser aceite e distribuída pelo Docker Hub comprova a equivalência estrutural dos artefactos gerados.
- **Partilha de camadas**: a deduplicação de camadas, baseada no hash do conteúdo, funciona de forma idêntica, independentemente da origem da imagem, garantindo eficiência no armazenamento e na transferência de dados.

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


## 6. Verificação da Persistência de Dados (Volumes)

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