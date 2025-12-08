# CA2

O objetivo deste class assignment foi introduzir a utilização de ferramentas de automação de builds, com especial foco em Gradle e contemplando também a exploração e implementação de uma ferramenta alternativa.

## Índice

- [GRADLE](#gradle)
  - [Introdução à ferramenta Gradle](#introdução-à-ferramenta-gradle)
  - [Build - Projects & Tasks ](#build--projects--tasks)
  - [Gradle Wrapper & JDK Toolchain](#gradle-wrapper--jdk-toolchain)
  - [Plugins](#plugins)
  - [Gestão de depencências](#gestão-de-dependências)
- [1. Parte 1](#1-parte-1)
  - [1.1 Preparação do projeto no GitHub](#11-preparação-do-projeto-no-github)
  - [1.2 Task runClient](#12-task-runclient)
  - [1.3 Task runServer](#13-task-runserver)
  - [1.4 Teste unitário](#14-teste-unitário)
  - [1.5 Task backupSrcFiles](#15-task-backupsrcfiles)
  - [1.6 Task archive (ZIP do backup)](#16-task-archive-zip-do-backup)
  - [1.7 Gradle Wrapper & JDK Toolchain](#17-gradle-wrapper--jdk-toolchain-1)
- [2. Parte 2](#2-parte-2)
  - [2.1 Criação do Projeto Base](#21-criação-do-projeto-base)
  - [2.2 Task deployToDev](#22-task-deploytodev)
    - [2.2.1 Estrutura da Task deployToDev](#221-estrutura-da-task-deploytodev)
    - [2.2.2 Task deleteFiles](#221-task-deletefiles)
    - [2.2.3 Task moveMainApp](#223-task-movemainapp)
    - [2.2.4 Task moveLibs](#224-task-movelibs)
    - [2.2.5 Task moveConfigFiles](#225-task-moveconfigfiles)
    - [2.2.6 Task deployToDev](#226-task-deploytodev)
  - [2.3 Task runDist](#23-task-rundist)
  - [2.4 Task javadoc](#24-task-javadoc)
- [3. Solução Alternativa](#3-solução-alternativa)
- [ANT](#ant)
  - [Introdução à ferramenta Ant](#introdução-à-ferramenta-ant)
  - [Build - Projects & Targets](#build--projects--targets)
    - [Projects](#project)
    - [Targets](#targets)
  - [Gestão de dependências com Ivy](#gestão-de-dependências-com-ivy)
    - [Ivy.xml](#ivyxml)
- [4. Parte 1](#4-parte-1)
  - [4.1 Configuração do ficheiro build.xml](#41-configuração-do-ficheiro-buildxml)
  - [4.2 Target runServer](#42-target-runserver)
  - [4.3 Teste unitário](#43-teste-unitário)
  - [4.4 Target backupSrcFiles](#44-target-backupsrcfiles)
  - [4.5 Target ZIP Archive](#45-target-zip-archive)
  - [4.6 Mecanismos semelhantes a Gradle Wrapper & JDK Toolchain no Ant](#46-mecanismos-semelhantes-a-gradle-wrapper--jdk-toolchain-no-ant)
- [5. Parte 2](#5-parte-2)
  - [5.1 Estrutura base do projeto Ant](#51-estrutura-base-do-projeto-ant)
  - [5.2 Configuração do ivy.xml](#52-configuração-do-ivyxml)
  - [5.3 Configuração do build.xml](#53-configuração-do-buildxml)
    - [5.3.1 Estrutura geral do build.xml](#531-estrutura-geral-do-buildxml)
    - [5.3.2 Declaração de Properties](#532-declaração-de-properties)
    - [5.3.3 Carregamento do Ivy (gestor de dependências)](#533-carregamento-do-ivy-gestor-de-dependências)
    - [5.3.4 Target init](#534-target-init)
    - [5.3.5 Target resolve (Resolução das Dependências)](#535-target-resolve-resolução-das-dependências)
  - [5.4 Target clean (Limpeza do Build)](#54-target-clean-limpeza-do-build)
  - [5.5 Target compile (Compilação do Projeto)](#55-target-compile-compilação-do-projeto)
  - [5.6 Target thinJar (Construção do JAR Básico)](#56-target-thinjar-construção-do-jar-básico)
  - [5.7 Target fatJar (Construção do JAR Executável SpringBoot)](#57-target-fatjar-construção-do-jar-executável-spring-boot)
  - [5.8 Target runApplication (Execução da Aplicação)](#58-target-runapplication-execução-da-aplicação)
  - [5.9 Target deployToDev](#59-target-deploytodev)
  - [5.10 Target runDist](#510-target-rundist)
  - [5.11 Target javadocZip](#511-target-javadoczip)
- [6. Autoavaliação](#6-autoavaliação)

---

# GRADLE

## Introdução à ferramenta Gradle

O Gradle é uma ferramenta de automação de builds utilizada para compilar código, gerir dependências, executar testes e empacotar aplicações. Surge como uma evolução dos sistemas anteriores, combinando a flexibilidade do Ant com a organização e convenção do Maven, oferecendo uma solução mais moderna, eficiente e extensível.

Uma das suas características mais distintivas é o facto de não utilizar ficheiros XML, ao contrário do Maven. Em vez disso, adota uma Domain-Specific Language (DSL) baseada em Groovy ou Kotlin, o que permite criar ficheiros de configuração mais concisos, expressivos e fáceis de manter (como build.gradle).

O Gradle estrutura o processo de build através de tarefas (tasks), onde cada tarefa representa uma unidade de trabalho — por exemplo, compileJava, test ou jar. Estas tarefas podem depender umas das outras, formando um grafo de execução que o Gradle resolve automaticamente.

Outra componente central é o Gradle Wrapper, considerado a forma padrão de executar builds. O Wrapper garante que todos os utilizadores e ambientes utilizam a mesma versão do Gradle, sem necessidade de instalação manual, assegurando consistência em projetos colaborativos ou pipelines de CI/CD.

Em suma, o Gradle distingue-se pela sua flexibilidade, pela capacidade de extensão através de plugins, pela rapidez (graças a mecanismos como incremental builds) e pela facilidade de integração em processos DevOps. Estas características tornam-no adequado tanto para projetos simples como para aplicações empresariais complexas.



## Build – Projects & Tasks

No Gradle, o processo de build é estruturado a partir de dois elementos fundamentais: projects e tasks. Estes constituem a base do sistema e determinam a forma como o Gradle organiza, interpreta e executa as operações necessárias para compilar, testar e distribuir uma aplicação.

Um project representa uma unidade lógica dentro do build. Pode corresponder a uma aplicação completa, a uma biblioteca, a um módulo ou a qualquer componente que necessite de ser construído. Cada projeto possui a sua própria configuração — dependências, plugins e definições de tarefas — normalmente especificadas no ficheiro build.gradle.

Um build pode conter apenas um projeto (estrutura monolítica) ou vários subprojetos (estrutura multi-módulo). Quando existem vários módulos, o Gradle gere a relação entre eles através do ficheiro settings.gradle, que define os projetos pertencentes ao build e a sua organização. Esta abordagem modular facilita a reutilização de componentes, simplifica manutenção e permite realizar builds parciais mais eficientes.



As tasks são as unidades de trabalho executadas pelo Gradle. Cada task representa uma ação concreta, como compilar código, processar recursos, executar testes, gerar documentação ou criar artefactos empacotados (JAR, ZIP, etc.). As tasks podem ser definidas manualmente pelo utilizador ou disponibilizadas automaticamente por plugins como o Java Plugin ou o Application Plugin.



Cada task possui duas fases fundamentais:



- Configuration phase — o Gradle interpreta o build script e configura todas as tasks, independentemente de serem executadas.



- Execution phase — o Gradle executa apenas as tasks solicitadas e todas as tarefas das quais estas dependem.



Além disso, uma task pode definir ações prévias e posteriores através dos blocos doFirst e doLast, permitindo ajustar de forma granular o comportamento do build.

## Gradle Wrapper & JDK Toolchain

O Gradle Wrapper é o mecanismo recomendado para executar qualquer build em Gradle, pois garante que o projeto utiliza sempre a mesma versão da ferramenta, independentemente do ambiente de desenvolvimento. Os scripts gradlew e gradlew.bat permitem executar o build sem que o utilizador tenha o Gradle instalado, descarregando automaticamente a versão especificada no projeto. Este comportamento assegura builds consistentes, previsíveis e adequados para integração contínua.

Além disso, o Gradle disponibiliza o conceito de JDK Toolchain, que permite declarar explicitamente a versão do Java a utilizar. Quando a versão especificada não está presente localmente, o Gradle pode instalá-la ou configurar a toolchain apropriada. Este mecanismo evita incompatibilidades entre ambientes e garante que todo o processo de build decorre com o JDK correto.

A utilização conjunta do Wrapper e da JDK Toolchain padroniza tanto a ferramenta de build como o runtime Java, promovendo a fiabilidade, portabilidade e estabilidade do ciclo de desenvolvimento.

## Plugins

Os plugins são um dos mecanismos centrais de extensão da lógica de build no Gradle. Um plugin pode introduzir novas tasks, configurações, convenções e comportamentos que facilitam a automatização e organização do projeto. Existem três categorias principais:

- Plugins core — incluídos nativamente no Gradle (Java Plugin, Application Plugin, Distribution Plugin, etc.).

- Plugins da comunidade — disponibilizados no Gradle Plugin Portal para funcionalidades adicionais.

- Plugins personalizados — criados pelos utilizadores para encapsular lógica reutilizável.



O Java Plugin é particularmente importante, pois adiciona tasks relacionadas com o ciclo de vida de aplicações Java (compileJava, test, javadoc, jar) e define a estrutura de diretórios padrão. O Application Plugin, por sua vez, permite executar a aplicação através da task run e gerar distribuições completas com scripts de arranque.



Através dos plugins, o Gradle adapta-se facilmente a diferentes tipos de projetos e necessidades, promovendo uma lógica de build clara e extensível.



## Gestão de dependências

O sistema de gestão de dependências do Gradle permite declarar, resolver e integrar automaticamente bibliotecas externas necessárias ao projeto. Para definir uma dependência, especifica-se o group, o name e a version, que o Gradle obtém automaticamente a partir dos repositórios configurados, como o Maven Central.

As dependências são organizadas em configurations, que determinam o contexto em que cada biblioteca será utilizada. Entre as mais comuns encontram-se:

* implementation — para dependências usadas em compilação e execução.

* api — expõe dependências a outros módulos que utilizam o projeto.

* compileOnly — utilizada apenas em tempo de compilação.

* runtimeOnly — necessária apenas em execução.

* testImplementation / testRuntimeOnly — específicas para o ambiente de testes.

O Gradle também lida automaticamente com dependências transitivas e inclui mecanismos de resolução de conflitos entre versões, melhorando a fiabilidade do processo.

Este sistema simplifica de forma significativa a gestão de bibliotecas externas, reduzindo erros manuais, eliminando downloads repetidos e garantindo builds consistentes.



# 1. Parte 1

A Parte 1 do trabalho teve como principal finalidade proporcionar um primeiro contacto prático com a ferramenta Gradle, permitindo compreender a sua estrutura, funcionamento e capacidade de automatização de tarefas.



## 1.1 Preparação do projeto no GitHub

A preparação do projeto no GitHub consistiu na criação de uma pasta específica para a Parte 1 do CA2 e na integração da aplicação base fornecida, garantindo a sua organização no repositório do grupo. Para desenvolver as funcionalidades de forma controlada, foram criados branches dedicados a cada tarefa, facilitando o isolamento de alterações e a gestão do código.

Foram também criadas tags para marcar as versões relevantes, permitindo um acompanhamento claro da evolução do projeto. Adicionalmente, assegurou-se que o repositório não incluía ficheiros desnecessários, como o .git da aplicação original, mantendo um histórico limpo e adequado ao trabalho.

Esta preparação inicial permitiu estabelecer uma estrutura organizada e alinhada com boas práticas de versionamento, essencial para o desenvolvimento das restantes etapas da Parte 1.

## 1.2 Task runClient

Seguindo as instruções presentes no README.md da aplicação fornecida, procedeu-se à compilação do projeto, à execução do servidor e à abertura de vários clientes através das tasks disponibilizadas. Após iniciar o servidor e ligar diferentes clientes, foi possível experimentar o funcionamento do chat multithreaded, testar a atribuição de nomes únicos e observar a difusão das mensagens entre os utilizadores.

![chatter](imagens/chatter.png)

![chatter mensagem](imagens/chatter_mensagem.png)


## 1.3 Task runServer


Implementada a nova task runServer no ficheiro build.gradle

![Task RunServer](imagens/Task_RunServer.png)

A task é do tipo `JavaExec`, permitindo que o Gradle execute diretamente uma aplicação Java sem necessidade de recorrer à linha de comandos ou a um IDE. 

Os principais elementos configurados são:

```
- dependsOn: classes — garante que o código é compilado antes de a aplicação ser executada.

- group = "DevOps" — organiza a task no grupo DevOps, facilitando a sua visualização.

- classpath = sourceSets.main.runtimeClasspath — define o conjunto de dependências necessárias em tempo de execução.

- mainClass = 'basic_demo.ChatServerApp' — especifica a classe que contém o método main responsável por iniciar o servidor.

- args '59001' - define a porta utilizada pelo servidor.
```

Após a implementação, o servidor pode ser iniciado através do comando:

```
./gradlew runServer
```

Este comando assegura a compilação do projeto e executa a classe ChatServerApp, iniciando o servidor na porta 59001.

## 1.4 Teste unitário

Foi adicionada ao projeto a dependência necessária para executar testes unitários com JUnit. 

![Teste Unitário](imagens/Dependencia_Teste_Unitario.png)

```
- testImplementation: indica que a biblioteca será utilizada apenas no contexto de testes. Isto significa que a dependência não será incluída no classpath de produção, sendo carregada apenas quando as tasks de teste forem executadas.

- 'junit:junit:4.13.2': especifica a biblioteca de testes JUnit na versão 4.13.2. Como foi utilizada a biblioteca JUnit 4, não é necessário ativar ou configurar o JUnit Platform. O Gradle reconhece automaticamente testes escritos com JUnit 4 quando a dependência junit:junit:4.13.2 está presente, permitindo a sua execução sem qualquer configuração adicional.
```

De seguida, foi criada uma classe simples de teste para validar a correta configuração do ambiente de testes. A configuração no ficheiro build.gradle ficou da seguinte forma:

![Teste Unitário](imagens/Teste_Unitario.png)


Este teste simples verifica se o ambiente de testes foi corretamente configurado, confirmando que as asserções do JUnit estão a ser executadas conforme esperado.

Para executar os testes unitários do projeto, utiliza-se o seguinte comando Gradle:

```
./gradlew test
```

Este comando compila os testes, executa-os e apresenta um relatório detalhado na consola, indicando quais os testes que passaram, foram ignorados ou falharam. Os relatórios completos podem ainda ser consultados na diretorio:

```
build/reports/tests/test/
```
![Teste Unitário](imagens/Build_Report_Tests.png)


Dentro desta pasta encontra-se o ficheiro index.html, que apresenta o relatório dos testes numa interface gráfica acessível através do navegador. Este ficheiro inclui:

- o número total de testes executados, falhados e bem-sucedidos;

- tempos de execução;

- detalhes sobre cada teste individual;

- mensagens de erro ou stack traces nos casos de falha.

Através deste relatório, é possível obter uma visão clara e organizada do estado dos testes do projeto, facilitando a identificação e correção de eventuais problemas.

![Relatório de Testes](imagens/Index.png)

## 1.5 Task backupSrcFiles

Foi implementada uma nova task destinada a gerar backups do diretório `src`, utilizando um nome baseado na data atual para garantir a preservação de diferentes versões.

A task adicionada ao ficheiro build.gradle tem a seguinte configuração:

![Backup_files](imagens/Backup_files.png)


A configuração da task funciona da seguinte forma:

```
- from 'src/' — indica que os ficheiros a copiar se encontram no diretório src, que contém o código-fonte da aplicação.

- into "backup/backup-${today}" — define o diretório de destino, criando automaticamente uma pasta cujo nome contém a data atual.
```

A utilização da variável `today` assegura que cada execução gera uma nova pasta de backup, evitando sobrescrições e permitindo manter um histórico completo das versões do código-fonte.

Com esta implementação, sempre que a task é executada, o Gradle cria uma nova cópia do diretório `src` dentro da pasta `backup/`, organizada por data, garantindo assim um mecanismo simples e eficaz de versionamento manual.

Para executar o processo de backup através da task criada no Gradle, basta utilizar o seguinte comando:

```
./gradlew backupSrcFiles
```

Após a execução, será criada uma nova pasta no diretório `backup/`, contendo uma cópia atualizada de todos os ficheiros presentes em `src`.

![Backup_project_tree](imagens/Backup_project_tree.png)


## 1.6 Task archive (ZIP do backup)

Após a implementação da task `backupSrcFiles`, foi criada uma segunda task destinada a gerar um ficheiro ZIP contendo o backup produzido. O objetivo é automatizar o processo de compressão e garantir que cada arquivo gerado é único, evitando sobrescrições.

A task implementada no ficheiro build.gradle apresenta a seguinte configuração:

![ArchiveZip](imagens/ArchiveZip.png)

Principais elementos da configuração:

```
- type: Zip — indica que a task tem como finalidade criar um ficheiro ZIP.

- dependsOn backupSrcFiles — assegura que o backup é criado antes da compressão, garantindo que o ZIP contém sempre a versão mais recente do diretório src.

- def today = LocalDate.now() — obtém a data atual, utilizada na criação de nomes únicos para os ficheiros.

- from "backup/backup-${today}" — define o diretório a ser comprimido, correspondente ao backup gerado no próprio dia.

- destinationDirectory.set(file("archiveBackup")) — especifica o local onde o ZIP será armazenado.

- archiveBaseName = "archiveBackup-${today}" — define o nome base do ficheiro ZIP, incorporando a data.

- archiveExtension = 'zip' — define a extensão do ficheiro gerado.
```

Esta configuração garante que, sempre que a task é executada, é criado automaticamente um novo ficheiro ZIP contendo o backup mais recente, organizado de forma clara e sem substituir ficheiros anteriores.

Para gerar o ficheiro ZIP, basta executar o comando:
```
./gradlew archive
```

No final da execução, o ficheiro compactado é colocado no diretório `archiveBackup/`, com um nome que inclui a data atual, garantindo a criação de versões arquivadas e preservando o histórico de backups.

![archiveBackup_Project_Tree](imagens/archiveBackup_Project_Tree.png)


## 1.7 Gradle Wrapper \& JDK Toolchain

O Gradle Wrapper (gradlew) garante que todos os utilizadores do projeto utilizam exatamente a mesma versão do Gradle, sem necessidade de instalação manual na máquina. Isto assegura reprodutibilidade total do build.

O JDK Toolchain garante que o projeto é compilado e executado com a versão correta do Java (JDK 17 neste projeto). Mesmo que existam outras versões instaladas localmente, o Toolchain deteta automaticamente a versão correta e faz o download da mesma se necessário.

```
./gradlew -q javaToolChain
```

Output gerado:

![WrapperToolchain](imagens/WrapperToolchain.png)



O Gradle identifica vários JDKs, mas utiliza apenas o que corresponde ao languageVersion = 17, garantindo consistência do ambiente de build em qualquer máquina.

# 2. Parte 2
A segunda parte do CA2 teve como objetivo principal converter a aplicação Spring Boot “Building REST Services with Spring” de Maven para Gradle, explorando o funcionamento do Gradle como ferramenta de build moderna e extensível.

## 2.1. Criação do Projeto Base

### 2.1.1 Inicialização do Projeto
Para iniciar a Parte 2 do CA2, foi criada uma nova pasta dedicada exclusivamente ao desenvolvimento desta etapa. Dentro desta pasta, procedeu-se à criação de um projeto Gradle utilizando o comando:
```
gradle init
```

Este comando gera a estrutura base de um projeto Gradle, incluindo:

- ficheiro build.gradle inicial,

- diretórios padrão (src/main/java, src/test/java, etc.),

- configuração básica do wrapper (scripts gradlew e gradlew.bat).

A utilização do gradle init garante que o projeto parte de uma estrutura estável e reproduzível, seguindo as convenções oficiais da ferramenta.

Após a criação da estrutura inicial, o passo seguinte consistiu em substituir o conteúdo da pasta src/ pelo conteúdo da pasta links disponibilizada na aplicação Building REST Services with Spring.

### 2.1.2 Adição dos plugins
Após substituir o conteúdo da pasta `src/` pelo código fornecido na aplicação Building REST Services with Spring, foi necessário configurar o ficheiro build.gradle de forma a incluir todos os plugins e dependências essenciais ao funcionamento da aplicação Spring Boot.

A configuração do `build.gradle` passou a incluir:

![plugin](imagens/plugins.png)

Descrição dos plugins:
```
- application — permite definir e executar a aplicação por meio de um mainClass.

- org.springframework.boot — adiciona suporte a aplicações Spring Boot, incluindo o empacotamento automático num fat jar (bootJar) e integração com o servidor embutido Tomcat.

- dependency-management — garante controlo consistente das versões das dependências, evitando conflitos e assegurando compatibilidade entre módulos Spring.
```
### 2.1.3 Repositório
O projeto utiliza o Maven Central, repositório padrão e amplamente utilizado para resolução de dependências Java.

![repositorio](imagens/repositorio.png)

### 2.1.4 Adição das dependências

As seguintes dependências foram adicionadas ao `build.gradle`:

![dependencias](imagens/dependencias.png)

As dependências adicionadas têm funções específicas:

- Dependências principais da aplicação

    ```
    spring-boot-starter-web
    Permite criar APIs REST, incluindo suporte para Tomcat, Jackson e MVC.

    spring-boot-starter-data-jpa
    Adiciona suporte para persistência de dados com Hibernate e JPA.

    spring-boot-starter-hateoas
    Permite implementar APIs REST com navegação baseada em hipermédia (HATEOAS).

    com.h2database:h2
    Base de dados em memória usada para desenvolvimento e testes.
    ```
- Dependências adicionais

    ```
    libs.guava
    Biblioteca utilitária da Google, utilizada pelo código base.
    ```
- Dependências de teste

    ```
    testImplementation libs.junit
    Inclui o JUnit para execução de testes automatizados.
    ```

### 2.1.5 Configuração da Toolchain Java
A aplicação utiliza o JDK 17, garantindo consistência entre ambientes de desenvolvimento, mesmo que existam várias versões instaladas no sistema.

![toolchain](imagens/toolchainjdk.png)

### 2.1.6 Definição da classe principal
Esta configuração define a classe responsável pela inicialização da aplicação Spring Boot.

![mainApplication](imagens/mainApplication.png)

### 2.1.7 Metadados do projeto
Estes campos permitem identificar a versão da aplicação e são posteriormente utilizados noutras tasks, como deployToDev.

![metadados](imagens/metadados.png)

### 2.1.8 Execução da Aplicação com bootRun

Após a configuração do projeto e integração das dependências Spring Boot, a aplicação pôde ser executada utilizando a task nativa:
```
./gradlew bootRun
```

Esta task é disponibilizada automaticamente pelo plugin org.springframework.boot e tem como função:

- arrancar o servidor embutido Tomcat,

- carregar o contexto da aplicação Spring,

- inicializar a base de dados em memória H2,

- executar o código definido na classe principal PayrollApplication.

Depois de concluído o arranque, o servidor fica disponível em:
```
http://localhost:8080
```

## 2.2 Task deployToDev

A deployToDev é uma task personalizada criada para automatizar o processo de deployment da aplicação Spring Boot para um ambiente de desenvolvimento interno (DEV). Esta task foi construída utilizando tipos de tasks nativos do Gradle como Delete, Copy e filtros como ReplaceTokens.

O objetivo é garantir que o artefacto principal, as dependências necessárias e os ficheiros de configuração são copiados para uma estrutura organizada dentro de:

```
build/deployment/dev/
```

### 2.2.1 Estrutura da Task deployToDev

A task final depende de várias subtarefas, executadas em sequência:

- deleteFiles — limpa o diretório de deployment

- moveMainApp — copia o artefacto principal (bootJar)

- moveLibs — copia apenas as dependências necessárias em runtime

- moveConfigFiles — copia ficheiros .properties, substituindo tokens

- deployToDev — task agregadora final

### 2.2.1 Task deleteFiles

Esta task remove o diretório build/deployment/dev, garantindo que o deployment é sempre feito numa pasta limpa:

![deleteFiles](imagens/deleteFiles_gradle.png)
Principais elementos da configuração:
```
- type: Delete — indica que a task remove ficheiros ou diretórios.

- delete "$buildDir/deployment/dev" — define o diretório que será apagado antes do deployment.
```

Para executar apenas esta task:
```
./gradlew deleteFiles
```

### 2.2.3 Task moveMainApp

Esta task copia o JAR gerado pelo Spring Boot (bootJar) para o diretório de deployment:

![moveMainApp](imagens/moveMainApp.png)

Principais elementos da configuração:
```
- type: Copy — indica que a task irá copiar ficheiros.

- dependsOn deleteFiles — garante que a pasta está limpa antes da cópia.

- dependsOn bootJar — certifica que o JAR está atualizado.

- from bootJar.archiveFile — define o artefacto a copiar.

- into "$buildDir/deployment/dev" — define a localização do deployment.
```

Para executar:
```
./gradlew moveMainApp
```


![moveMainApp](imagens/moveMainAppTree.png)

### 2.2.4 Task moveLibs

Para que a aplicação possa ser executada fora do Gradle, é necessário copiar também todas as dependências utilizadas em runtime.

A task utilizada foi:

![moveLibs](imagens/moveLibs.png)

Principais elementos da configuração:
```
- configurations.runtimeClasspath — inclui apenas as dependências necessárias em execução.

- into "dev/lib" — estrutura organizada tal como num deployment real.

- dependsOn moveMainApp — garante ordem de execução correta.
```

Para executar:
```
./gradlew moveLibs
```

![moveLibsTree](imagens/moveLibsTree.png)


### 2.2.5 Task moveConfigFiles

Para suportar configurações específicas do ambiente DEV, foi criada uma task dedicada a copiar os ficheiros *.properties para o diretório de deployment, aplicando substituição automática de tokens — como a versão da aplicação ou a data de build.

Para esse efeito, foi adicionado ao projeto um ficheiro de configuração denominado application.properties, localizado no diretório:

```
src/main/resources/application.properties
```

Este ficheiro contém os tokens que serão substituídos dinamicamente durante o deployment:


![moveConfigFiles](imagens/application.png)


Explicação dos elementos:

```
app.version e app.buildDate — representam valores que serão automaticamente substituídos pela task moveConfigFiles, através do filtro ReplaceTokens.

@version@ → substituído pela versão definida no build.gradle

@timeStamp@ → substituído pela data da execução do deployment
```

Para executar:
```
./gradlew moveConfigFiles
```

![moveConfigFiles](imagens/moveConfigTree.png)

Ficheiro application.properties que resultou da task:

![moveConfigFiles](imagens/ResultadoMoveConfig.png)

### 2.2.6 Task deployToDev

Por fim, foi criada a task deployToDev, responsável por orquestrar todas as tasks anteriores num único comando:

![deployToDev](imagens/deployToDev.png)

Principais elementos da configuração:

```
- dependsOn moveConfigFiles — garante que todas as tasks anteriores foram executadas.

- doLast — imprime uma mensagem final confirmando o deployment.
```

Para executar todo o pipeline de deployment:
```
./gradlew deployToDev
```

## 2.3 Task runDist

A task `runDist` foi criada com o objetivo de executar a aplicação utilizando os scripts gerados pelo Gradle após a execução da task `installDist`. Esta abordagem simula um ambiente de distribuição real, onde a aplicação é executada a partir dos artefactos construídos num diretório de instalação.

A implementação no ficheiro `build.gradle` é a seguinte:

![runDist](imagens/runDist.png)


Descrição dos principais elementos:

```
- type: Exec - permite executar comandos no sistema operativo diretamente a partir do Gradle.

- dependsOn installDist - garante que a distribuição é gerada antes de executar a aplicação. A task installDist cria um diretório estruturado em: build/install/app/{bin/,lib/}

- appDir = ".../bin" - identifica a pasta onde os scripts executáveis são criados.

- Verificação do sistema operativo: no Windows, o script gerado termina em .bat e no Linux/macOS, o script não tem extensão

- commandLine exec - executa diretamente o script apropriado.
```

Execução da task:
```
./gradlew runDist
```

Quando executada, a task inicializa automaticamente a distribuição e arranca a aplicação a partir do script de arranque incluído na pasta bin.

![runDist](imagens/installDist.png)

## 2.4 Task javadoc

Para automatizar o processo de criação de documentação técnica, foi criada a task runDoc, que gera o Javadoc do projeto e compacta-o num arquivo ZIP.

A task depende da task javadoc nativa do Gradle e adiciona uma etapa extra para empacotar os ficheiros.

A implementação é a seguinte:

![javadoc](imagens/javadoc.png)

Descrição dos principais elementos:

```
deleteZip - usa esta task para limpar o diretório onde o ZIP será criado, garantindo que não existem ficheiros antigos.

- runDoc (type: Zip) - esta task depende da task javadoc, assegurando que a documentação é gerada antes de ser comprimida.

- from "$buildDir/docs/javadoc" - indica o diretório onde o Javadoc é colocado após a geração.

- destinationDirectory - define o diretório onde o ficheiro ZIP será guardado.

- archiveFileName='javadoc.zip' - nome do ficheiro final.

- doFirst - cria o diretório ZIP antes da compressão.

- doLast - imprime mensagem de sucesso ao terminar a operação.
```

Execução da task:
```
./gradlew runDoc
```

![javadoc](imagens/ziprundoc.png)



# 3. Solução Alternativa


Após comparação com outras ferramentas, decidimos optar pelo Ant, tendo em conta o facto de ser configurado em XML (que nos é mais familiar, visto que também já tivemos contacto com Maven) e de ter uma curva de aprendizagem mais baixa do que outras ferramentas.

A tabela abaixo, representa a comparação entre algumas das funcionalidades de diversas ferramentas:

| Ferramenta/<br/>Funcionalidade | Ant | Maven | Gradle | Bazel                          | Make |
|---------------------------|-----|-------|--------|--------------------------------|------|
| **Configuração**          | XML | XML (POM) | DSL Groovy/Kotlin | Starlark | Makefile (shell) |
| **Dependências**          | Manual/Ivy | Automáticas | Automáticas | Automáticas                    | Manual |
| **Convenção**             | Nenhuma | Forte | Flexível | Muito Forte                    | Nenhuma |
| **Velocidade**            | Moderada | Lenta | Rápida | Rápida                   | Rápida |
| **Curva de Aprendizagem** | Baixa | Média | Alta | Muito Alta                     | Baixa |
| **Verbosidade**           | Alta | Média | Baixa | Média                          | Baixa |

Como alternativa tecnológica ao Gradle, foi selecionada a ferramenta Apache Ant. Ant é um sistema de automação de builds baseado em XML que permite definir e encadear tarefas automatizadas, como compilação, execução de testes, cópia de ficheiros e geração de artefactos. Apesar de ser anterior a Gradle e menos utilizado no ecossistema moderno, continua funcional e totalmente compatível com projetos Java, o que o torna uma opção válida para este assignment.


# ANT

## Introdução à ferramenta Ant

O Apache Ant é uma ferramenta de automação de builds utilizada principalmente em projetos Java, sendo um dos primeiros sistemas amplamente adotados nesta área. Funcionando como um motor de execução baseado em tarefas (task runner), o Ant permite compilar código, estruturar diretórios, copiar ficheiros, executar testes e empacotar aplicações.

Ao contrário de ferramentas mais modernas como Gradle ou Maven, o Ant não segue convenções pré-definidas. Em vez disso, funciona de forma totalmente declarativa através de ficheiros XML — tipicamente o `build.xml` — nos quais o programador tem controlo total sobre cada passo do processo de build. Esta flexibilidade permite criar pipelines altamente personalizados, mas também implica maior esforço na definição das tarefas.

O Ant não possui um sistema de gestão de dependências nativo. No entanto, é comum complementá-lo com o Apache Ivy, um repositório e resolvedor de dependências que se integra facilmente com o Ant, permitindo declarar bibliotecas externas de forma semelhante ao Maven ou Gradle.

Em termos de funcionamento, um ficheiro Ant é composto por:

- Project — a unidade principal do build, contendo propriedades e targets.

- Targets — agrupamentos de tarefas que são executadas em sequência.

- Tasks — instruções concretas, como `<javac>`, `<copy>`, `<zip`, `<mkdir>`, `<delete>`, entre outras.

A execução de um target é feita através do comando:
```
ant <nomeDoTarget>
```
Em resumo, o Ant caracteriza-se por:

- elevada flexibilidade e controlo granular,

- nenhum conjunto de convenções obrigatório,

- uso extensivo de XML,

- grande dependência da configuração manual por parte do utilizador,

- facilidade de integração com ferramentas antigas e pipelines já existentes.

## Build – Projects & Targets

No Ant, o processo de build organiza-se em torno de projects e targets, que definem a lógica de construção da aplicação.

### Project

Um project representa a configuração principal do `build`. É aqui que são definidas propriedades globais, caminhos importantes para o projeto (como `src/` ou `build/`) e os targets disponíveis. Um mesmo projeto pode conter qualquer número de targets, dependendo do nível de automação pretendido.

Ao contrário do Gradle ou Maven, o Ant não estabelece convenções sobre a estrutura de diretórios:
todo o layout deve ser especificado manualmente.

### Targets

Um target é um conjunto de tarefas que executa uma ação específica, como:

- compilar código (`<javac>`),

- criar diretórios (`<mkdir>`),

- copiar ficheiros (`<copy>`),

- eliminar pastas (`<delete>`),

- criar arquivos ZIP ou JAR (`<zip>`, `<jar>`).

Cada target pode depender de outros, permitindo criar sequências organizadas de execução. Exemplo:
```
<target name="build" depends="clean,compile,package">
```
Ao correr:
```
ant build
```
O Ant executa automaticamente todos os targets listados em `depends`, na ordem correta.

## Gestão de dependências com Ivy
Como o Ant não inclui um mecanismo nativo para gestão de dependências, tornou-se comum complementar esta ferramenta com o Apache Ivy, um sistema externo que adiciona ao Ant capacidades semelhantes às do Gradle ou Maven.

O Ivy integra-se diretamente no ciclo de build do Ant e permite:

- Declarar dependências externas num ficheiro próprio (ivy.xml);

- Resolver automaticamente bibliotecas a partir de repositórios Maven e Ivy;

- Controlar versões e evitar conflitos entre JARs;

- Organizar o classpath do projeto sem recorrer à inclusão manual de ficheiros.

### Ivy.xml

O ivy.xml funciona como o “pom.xml” do Maven ou o bloco dependencies do Gradle.
Aqui listam-se todas as bibliotecas necessárias ao projeto:

```
<dependencies>
    <dependency org="org.springframework.boot" name="spring-boot-starter-web" rev="3.1.2"/>
    <dependency org="com.h2database" name="h2" rev="2.2.220"/>
</dependencies>
```
Cada dependência é identificada pelo:

- org — grupo/organização,

- name — artefacto,

- rev — versão.

O Ivy é responsável por localizar estes artefactos no repositório definido e descarregá-los.

As principais vantagens do Ivy no Ant:

- Automatiza totalmente a gestão de dependências, eliminando a necessidade de guardar JARs no repositório;

- Evita conflitos de versões, fazendo resolução automática;

- Reduz tamanho do projeto, pois os JARs não precisam de ser versionados;

- Proporciona compatibilidade com o ecossistema Maven, mesmo em projetos antigos.

As principais desvantagens:

- Requer configuração manual (não é integrado nativamente como em Gradle ou Maven);

- A sintaxe XML tende a ser mais verbosa;

- A manutenção de ivy.xml pode ser mais trabalhosa que o bloco DSL do Gradle.

# 4. Parte 1
Na primeira parte da alternativa tecnológica foi explorado o Apache Ant como ferramenta de build, com o objetivo de compreender e reproduzir manualmente tarefas essenciais normalmente automatizadas por ferramentas modernas como Maven ou Gradle.

## 4.1 Configuração do ficheiro build.xml

De forma a iniciar o projeto, foi necessário configurar manualmente a base do ficheiro build.xml, de forma a permitir a criação da estrutura de diretórios definida. Para além disso, foram descarregadas manualmente para o diretório `lib` as dependências necessárias.

A introdução das várias propriedades nesta fase, permitiu definir os diferentes diretórios que posteriormente criamos com o target init.

![ant_properties](imagens/ant_properties.png)

Foram então criados os targets base do ficheiro (`init`, `clean`, `compile` e `jar`), de acordo com as figuras abaixo.

* Targets `init` e `clean`:
![init_clean_ant](imagens/target_init_clean.png)
* Target `compile`:
![compile_ant](imagens/target_compile_part1.png)
* Target `jar`:
![jar_ant](imagens/target_jar_part1.png)


O target "init", executado através do comando `ant init` levou à criação dos diretórios build e build/classes. Foi também criada um target "clean", que, quando executado, permite remover o diretório build criado após a execução do target "init".

![ant_init_tree](imagens/ant_init_tree.png)

Descrição dos principais elementos dos quatro targets:
```
init:

- <mkdir> - cria o diretório ${classes.dir} 


clean:

- <delete> - remove o diretório ${build.dir} e todo o seu conteúdo


compile:

- <mkdir> - cria o diretório ${test.classes.dir}

- <javac> - compila os conteúdos do diretório ${src.dir} e coloca os ficheiros compilados em ${classes.dir}

- <fileset> - seleciona todos os ficheiros dentro do diretório ${lib.dir} que sejam do tipo JAR 

- <copy> - copia ficheiros do diretório src/main/classes para ${classes.dir}


jar:

- <jar> - cria ficheiro JAR no diretório de destino ${jar.dir} com o nome basic_demo.jar 

- <fileset - seleciona os ficheiros a incluir no JAR

- <manifest> - cria o ficheiro de metadados do JAR

- <attribut> - adiciona atributo no manifest, indicando o nome e o nome da main class, permitindo a posterior execução do JAR 
```

Os targets "compile" e "jar" (que permitem compilar os ficheiros java, e criar um ficheiro do tipo JAR, respetivamente), quando executados, dão origem à seguinte estrutura:

![ant_jar_tree](imagens/ant_jar_tree.png)


## 4.2 Target runServer

Antes de configurar o target runServer, foi criado o target runClient (que pode ser executado com o comando `ant runClient`), com a seguinte configuração:

![ant_runClient](imagens/ant_runClient.png)



De seguida, introduziu-se a configuração da target runServer no ficheiro build.xml:

![ant_runServer](imagens/ant_runServer.png)

Descrição dos principais elementos de ambos os targets:

```
- <java> - identifica a classe do projeto java que contém o método main()

- fork="true" - executa o programa Java num novo processo separado, tendo em conta que a aplicação inclui cliente e servidor

- <classpath> - define classpath utilizado aquando da execução do Java

- <pathelement> - adiciona ficheiro JAR basic_demo.jar ao diretório ${jar.dir}

- <fileset> - seleciona todos os ficheiros no diretório ${lib.dir} que incluam a extensão .jar

- <arg> - identifica argumentos utilizados no método main(String[] args), neste caso para identificar o endereço e o porto do servidor
```

Ambos os targets dependem da execução do target `jar`, de forma a garantir a compilação dos ficheiros java e a criação do ficheiro JAR.

Para executar este target, utiliza-se o comando `ant runServer`.


## 4.3 Teste unitário

Foi criado um teste unitário simples no diretório src/test/java, com o nome UnitTest.java.

Com o objetivo de permitir a execução do teste, adicionaram-se dois novos targets ao ficheiro build.xml:

* O primeiro, "compileTests", que depende do target "compile", compila os testes:

![target_compileTests](imagens/target_compileTests.png)

Descrição dos principais elementos:

```
- <javac> - compila os ficheiros java presentes no diretório ${test.src.dir} e coloca-os no diretório ${test.classes.dir}

- includeantruntime="false" - não inclui as dependências do Ant

- <classpath> - identifica o diretório onde se encontram as classes principais ${classes.dir}, de forma a que os testes tenham acesso a estas

- <fileset> - seleciona os ficheiros do tipo JAR presentes no diretório ${lib.dir}, nomeadamente a framework dos testes (JUnit) e o Hamcrest (que permite as "assertions" dos testes) 
```


* O segundo target incluído, "test", depende do primeiro e permite a execução do teste.

![target_runTests](imagens/target_runTests.png)

Descrição dos principais elementos:

```
- <mkdir> - cria o diretório onde serão colocados os relatórios dos testes

- <junit> - executa os testes num processo à parte (fork="true"), imprimindo os resultados no terminal (printsummary="yes")

- <classpath> - define onde se encontram as classes principais e as classes de teste compiladas 

- <fileset> - seleciona a framework JUnit e a biblioteca Hamcrest

- <formatter> - define formatação dos relatórios, neste caso em texto simples ("plain")

- <batchtest> - executa os vários testes em batch, guardando os relatórios no diretório previamente criado para tal
```

Para executar este target, utilizamos o comando `ant test`.

Este comando resulta na criação da estrutura de diretórios e ficheiros representada abaixo

![ant_test.png](imagens/ant_test.png)


---

## 4.4 Target backupSrcFiles

À semelhança do procedimento realizado em Gradle, foi criada no Ant um target dedicada à criação de backups do diretório `src`, garantindo a preservação segura do código-fonte. Este target, denominado `backupSrcFiles`, gera automaticamente uma pasta de backup identificada por um timestamp, evitando a sobrescrição de versões anteriores e permitindo manter um histórico organizado das diferentes iterações do projeto.

Para assegurar que cada backup é guardado com um nome único, foi primeiro definida no ficheiro `build.xml` uma propriedade baseada num timestamp. Esta propriedade é responsável por gerar uma marca temporal que identifica cada versão do backup, garantindo que nenhuma execução substitui ficheiros previamente armazenados.

A configuração adicionada ao ficheiro `build.xml` foi a seguinte:

![timestamp_Ant](imagens/timestamp_Ant.png)

Descrição dos elementos:

```
- <tstamp> — cria e formata um timestamp.

- property="today" — guarda o valor gerado na propriedade today, que será usada posteriormente nos nomes das pastas de backup.

- pattern="yyyy-MM-dd_HH-mm-ss" — define o formato da data e hora, assegurando que cada execução produz um identificador único.
```

Esta propriedade é fundamental para que cada backup seja armazenado num diretório distinto, preservando um histórico completo das versões do código-fonte.


Após a definição do timestamp, foi criado o target responsável por gerar o backup propriamente dito:

![backup_ant](imagens/backup_ant.png)



Descrição dos elementos:
```
- <mkdir> — cria a pasta backup/backup-${today}, onde ${today} corresponde ao timestamp gerado.

- <copy> — copia todo o conteúdo de src para o novo diretório de backup.

- <fileset dir="src"/> — define quais os ficheiros e diretórios a copiar.
```


O target é executado com:

```
ant backupSrcFiles
```


Após a execução, é criada automaticamente uma nova pasta de backup contendo todos os ficheiros presentes no diretório `src`, confirmando que a target funciona como esperado.

![backup_tree_Ant](imagens/backup_tree_Ant.png)



## 4.5 Target ZIP Archive

Para permitir a compressão do backup num ficheiro ZIP, foi adicionado ao ficheiro `build.xml` um target denominado `archive`. Este target tem como função comprimir a pasta de backup previamente gerada, produzindo um ficheiro .zip organizado e identificado pela data e hora da execução.

A configuração introduzida no ficheiro é a seguinte:
![ZIP_ant](imagens/ZIP_ant.png)


Descrição dos elementos utilizados:
```
- depends="backupSrcFiles" — garante que a compressão apenas é executada após a criação do backup, assegurando que o ZIP contém sempre a versão mais recente dos ficheiros.

- <mkdir> — cria o diretório archiveBackup, onde o ficheiro ZIP será guardado.

- <zip> — comprime o conteúdo da pasta backup/backup-${today} e gera um ficheiro denominado archiveBackup-${today}.zip.
```

Para gerar o ficheiro ZIP, foi executado o seguinte comando na linha de comandos:
```
ant archive
```

Após a execução, foi criado automaticamente o arquivo ZIP dentro da pasta archiveBackup.

![archiveBackup_tree_ant](imagens/archiveBackup_tree_ant.png)

## 4.6 Mecanismos semelhantes a Gradle Wrapper & JDK Toolchain no Ant

Ao contrário do Gradle, o Ant não disponibiliza um mecanismo equivalente ao Wrapper nem ao JDK Toolchain.

Enquanto o Gradle é capaz de descarregar automaticamente a versão correta do Gradle e do JDK e aplicá-las no projeto, garantindo que todos os utilizadores trabalham num ambiente de build idêntico e reprodutível, o Ant não oferece essa funcionalidade.

No Ant, é necessário que o programador instale manualmente a versão correta do JDK, instale manualmente a versão correta do Ant e configure corretamente as variáveis de ambiente em cada máquina onde o projeto será executado.

Isto significa que, por padrão, o Ant não garante reprodutibilidade do ambiente de build. A consistência entre máquinas depende exclusivamente da configuração manual feita pelos utilizadores. Consequentemente, pequenas diferenças de versão ou configuração podem originar comportamentos diferentes durante a compilação ou execução do projeto — algo que o Gradle evita.


# 5. Parte 2

A alternativa tecnológica escolhida para substituir o Maven ou o Gradle foi Apache Ant, em conjunto com Apache Ivy para gestão de dependências.
Esta secção descreve como o projeto Building REST Services with Spring foi convertido de Maven para Ant, incluindo a configuração do sistema de dependências, tarefas de build, criação de JARs e execução da aplicação.

## 5.1 Estrutura base do projeto Ant

Para migrar para Ant, foi necessário substituir toda a lógica de build do Maven por:

- um ficheiro build.xml, contendo targets Ant,

- um ficheiro ivy.xml, contendo as dependências anteriormente definidas em pom.xml,

- configuração de diretórios e targets equivalentes ao processo de build Maven.

O objetivo era garantir que Ant conseguia compilar, gerar o JAR e executar a aplicação, tal como Maven faria.

A estrutura necessária para Ant foi organizada da seguinte forma:


![tree_ant](imagens/tree_ant.png)

Assim como Maven utiliza um ciclo de vida pré-definido, em Ant foi necessário criar manualmente targets que substituem:

- mvn clean

- mvn compile

- mvn package

- mvn spring-boot:run

## 5.2 Configuração do ivy.xml

A gestão de dependências é a parte mais crítica quando se migra um projeto Spring Boot de Maven para Ant, porque o Maven tem um sistema de dependências nativo (`pom.xml`) e o Ant não tem suporte nativo a dependências, ou seja, o Ivy precisa de ser configurado manualmente para desempenhar o papel que o Maven faz automaticamente

As dependências incluíram:
- Spring Boot Web

- Spring Data JPA

- Spring HATEOAS

- Spring Boot Loader

- H2 Database

- Guava 

![ivy](imagens/ivy.png)


## 5.3 Configuração do build.xml

O ficheiro `build.xml` é o elemento central quando se substitui o Maven por Ant.
Enquanto o Maven possui um ciclo de vida pré-definido (clean → compile → package → install), o Ant exige que todas as fases do build sejam explicitamente definidas.

### 5.3.1 Estrutura geral do build.xml

O `build.xml` começa com a definição do projeto e das bibliotecas Ant/Ivy necessárias:

![build](imagens/build_ivy_2.png)

```
- default="resolve" - Define o target que será executado caso o utilizador execute o comando 'ant'. Neste caso, a primeira ação do build será resolver dependências;

- Namespace ivy - Este namespace habilita o uso dos target fornecidos pelo Apache Ivy, como ivy:resolve (resolve as dependências definidas no ficheiro ivy.xml) e ivy:retrieve (descarrega e organiza os JARs das dependências num diretório local).
```

### 5.3.2 Declaração de Properties
As properties funcionam como variáveis globais reutilizáveis no build:

![build](imagens/properties.png)

Funções das propriedades:
```
- src.dir: Localização do código fonte (substitui Maven src/main/java).

- build.dir: Pasta de output de todo o build.

- classes.dir: Onde ficam as classes compiladas.

- lib.dir: Onde o Ivy coloca os JARs das dependências.

- jar.dir: Onde serão colocados os artefactos finais (thin e fat JARs).

- main-class: Necessário para o manifesto do JAR executável.
```
Estas variáveis tornam o ficheiro mais limpo, reutilizável e fácil de manter.

### 5.3.3 Carregamento do Ivy (gestor de dependências)
Como o Ant não tem suporte nativo para dependências, é necessário carregar o Ivy manualmente:
![build](imagens/ConfigIvy.png)

Tem a função de:

- Registar os targets ivy:resolve e ivy:retrieve.

- Permite ao Ant usar o ficheiro ivy.xml.

Sem esta configuração, o Ant não saberia como importar dependências.

### 5.3.4 Target init

O primeiro target configurada no `build.xml` foi a `init`, responsável por criar todos os diretórios necessários antes de iniciar o processo de build.
O Ant não cria diretórios automaticamente, ao contrário do Maven e Gradle, por isso este target assegura que a estrutura de build está corretamente preparada.

![build](imagens/init.png)

Principais elementos da configuração:

```
- <mkdir> — cria diretórios caso ainda não existam.

- lib/ — diretório onde o Ivy irá guardar as dependências resolvidas.

- ${classes.dir} — diretório onde serão armazenadas as classes compiladas.

- ${jar.dir} — diretório onde serão colocados os ficheiros JAR gerados.
```

Para executar apenas este target:
```
ant init
```

A estrutura criada garante que o restante processo de build decorre sem erros relacionados com diretórios inexistentes.

![build](imagens/ant init.png)

### 5.3.5 Target resolve (Resolução das Dependências)
O target resolve desempenha uma função equivalente ao que o Maven faria automaticamente: descarregar e organizar todas as dependências externas declaradas no ficheiro `ivy.xml`.

![build](imagens/resolvedependencies.png)

Principais elementos da configuração:
```
- <ivy:resolve> — lê o ficheiro ivy.xml e identifica todas as dependências necessárias.

- <ivy:retrieve> — descarrega os JARs e guarda-os em lib/default, seguindo o padrão definido.

- pattern="lib/[conf]/[artifact]-[type]-[revision].[ext]" — garante uma estrutura consistente para os artefactos.
```

Execução do target:
```
ant resolve
```

Após a execução, o diretório `lib/default` contém todas as dependências utilizadas no projeto Spring Boot.

![build](imagens/jar_ant.png)


## 5.4 Target clean (Limpeza do Build)

Este target remove completamente a pasta build/, funcionando como o equivalente ao comando mvn clean ou ./gradlew clean.

![build](imagens/clean_target.png)

Principais elementos:
```
- <delete dir="${build.dir}"/> — apaga todos os artefactos gerados anteriormente.
```

Execução:
```
ant clean
```

É recomendada antes de uma compilação completa, garantindo que não existem artefactos obsoletos.

## 5.5 Target compile (Compilação do Projeto)
O target `compile` é responsável por compilar o código fonte Java, bem como copiar os recursos da aplicação.

![build](imagens/target_compile.png)

Principais elementos:
```
- dependsOn resolve — garante que as dependências já foram descarregadas.

- <javac> — compila todo o código presente em src/main/java.

- compilerarg "--release 17" — compila o código para Java 17.

- compilerarg "-parameters" — necessário para funcionalidades de reflexão utilizadas pelo Spring.

- <classpath> — inclui todas as dependências descarregadas pelo Ivy.

- <copy> — copia ficheiros estáticos de src/main/resources para as classes compiladas.
```

Execução:

```
ant compile
```

No final, todas as classes ficam disponíveis em build/classes/.

![build](imagens/compiletree.png)

## 5.6 Target thinJar (Construção do JAR Básico)

O target thinJar gera um JAR simples, semelhante ao JAR gerado pelo Maven sem o plugin de Spring Boot.

![build](imagens/thinJar.png)

Principais elementos:
```
- dependsOn compile — garante que todas as classes estão compiladas.

- <jar destfile="thin_app.jar"> — cria o artefacto JAR básico.

- <manifest> Main-Class — define a classe principal da aplicação.

- basedir="${classes.dir}" — inclui apenas as classes compiladas no JAR.
```

Execução:
```
ant thinJar
```

Este JAR não é executável sem dependências, mas serve como artefacto base.

![build](imagens/thinJartree.png)

## 5.7 Target fatJar (Construção do JAR Executável Spring Boot)

O target mais complexo do build é a fatJar, que recria manualmente o comportamento do plugin spring-boot:repackage utilizado no Maven.

![build](imagens/fatJar1.png)

![build](imagens/fatJar2.png)

Principais elementos:
```
- Criação da estrutura BOOT-INF/classes e BOOT-INF/lib — exigida por JARs Spring Boot.

- <copy> classes → BOOT-INF/classes — adiciona o bytecode da aplicação.

- <copy> dependências → BOOT-INF/lib — adiciona todas as dependências resolvidas pelo Ivy.

- <unzip> spring-boot-loader — extrai o loader necessário para a execução do JAR.

- <jar> destfile="app-fat.jar" — cria o JAR final executável.

- Manifesto:
    Main-Class = org.springframework.boot.loader.JarLauncher
    Start-Class = payroll.PayrollApplication
```

Execução:
```
ant fatJar
```
![build](imagens/fatJarTree.png)

Após gerar o fat jar, este pode ser executado com:
```
java -jar build/libs/app-fat.jar
```

## 5.8 Target runApplication (Execução da Aplicação)

O target runApplication automatiza o arranque da aplicação Spring Boot, funcionando como o equivalente ao mvn spring-boot:run.

![build](imagens/runApplication.png)

Principais elementos:
```
- dependsOn fatJar — garante que a versão mais recente do JAR executável é sempre utilizada.

- <java jar="app-fat.jar" fork="true"> — executa a aplicação num processo separado.
```

Execução:
```
ant runApplication
```

O servidor embutido é iniciado e a aplicação fica disponível em:
```
http://localhost:8080/employees
```

## 5.9 Target deployToDev

Foi criado o target deployToDev, de forma a automatizar o deployment da aplicação Spring Boot, incluindo as várias subtarefas necessárias:

![target_deployToDev](imagens/target_depToDev.png)


Descrição dos principais elementos:

```
- <delete> - elimina o diretório ${build.dir} sempre que o target é executado

- <mkdir> - cria o diretório ${build.dir}/deployment 

- <copy> - copia para o diretório criado os ficheiros selecionados em <fileset>, nomeadamente todos os ficheiros do tipo JAR (dependências)

- <filterset> - define os filtros para os tokens "version" e timeStamp"

- <echo> - envia a mensagem que verifica o cumprimento de todos os passos do target
```

Para definir os tokens, foram introduzidas as propriedades associadas à versão e ao timestamp:

![timestamp_version_ant](imagens/timestamp_version_ant.png)


A execução do comando `ant deployToDev` resulta na seguinte estrutura (dentro do diretório lib, encontram-se todas as dependências necessárias):

![output_deployToDev](imagens/output_deployToDev.png)

## 5.10 Target runDist

Antes de configurar o target `runDist`, foi necessário configurar o target `installDist`, visto que este não está automaticamente incorporado em Ant, de forma a criar os scripts.

![target_installDist](imagens/target_installDist.png)

Descrição dos principais elementos:

```
- <delete> - apaga o diretório ${build.dir}/dist sempre que o target installDist é executado

- <mkdir> - volta a criar o diretório ${build.dir}/dist e os dois diretórios dentro deste

- <copy> - copia o fat jar (visto que este target depende do target fatJar) para o diretório ${build.dir}/dist/lib

- <echo> - cria o script destinado a Linux

- <chmod> - atribui as permissões necessárias para permitir ao utilizador a escrita, leitura e execução
```

De seguida, foi então configurado o target `runDist`, dependente de `installDist`, que permite executar o script previamente criado:

![target_runDist](imagens/target_runDist.png)

Descrição dos principais elementos:

```
- <chmod> - garante que o ficheiro possui as permissões necessárias

- <exec> - executa o script criado no target installDist
```

## 5.11 Target javadocZip

Tal como na tarefa anterior, foi, a princípio, necessário configurar manualmente o target `javadoc`, de forma a garantir a criação do ficheiro javadoc:

![target_javadoc](imagens/target_javadoc.png)

Descrição dos principais elementos:

```
- <mkdir> - cria o diretório ${build.dir}/docs/javadoc

- <javadoc> - gera o ficheiro javadoc no diretório anteriormente criado

- <fileset> - seleciona os ficheiros a incluir no ficheiro, nomeadamente, todos os ficheiros java no diretório ${src.dir] 

- <classpath> - identifica os ficheiros a incluir, nomeadamente as dependências e indica onde se encontram as classes já compiladas (pelo target compile)
```

Com o target `javadoc` criado, pudemos então criar o target `javadocZip`, de forma a criar um arquivo ZIP a partir do ficheiro criado anteriormente:

![target_javadoc_zip](imagens/target_javadoc_zip.png)

Descrição dos principais elementos:

```
- <zip> - seleciona o diretório onde será criado o ficheiro ZIP

- <zipfileset> - identifica o ficheiro que deve ser convertido em ZIP
```

A execução do comando `ant javadocZip` resulta na seguinte estrutura:

![output_javadocZip](imagens/output_javadocZip.png)

# 6. Autoavaliação
Consideramos que ambos os membros da equipa contribuiram de forma semelhante e equilibrada para o presente projeto. Assim sendo, a autoavaliação para cada membro corresponde a 50%, refletindo a divisão justa do trabalho e o igual empenho ao longo do seu decurso.































