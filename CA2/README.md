# CA2



## Introdução à ferramenta Gradle

O Gradle é uma ferramenta de automação de builds utilizada para compilar código, gerir dependências, executar testes e empacotar aplicações. Surge como uma evolução dos sistemas anteriores, combinando a flexibilidade do Ant com a organização e convenção do Maven, oferecendo uma solução mais moderna, eficiente e extensível.

Uma das suas características mais distintivas é o facto de não utilizar ficheiros XML, ao contrário do Maven. Em vez disso, adota uma Domain-Specific Language (DSL) baseada em Groovy ou Kotlin, o que permite criar ficheiros de configuração mais concisos, expressivos e fáceis de manter (como build.gradle).

O Gradle estrutura o processo de build através de tarefas (tasks), onde cada tarefa representa uma unidade de trabalho — por exemplo, compileJava, test ou jar. Estas tarefas podem depender umas das outras, formando um grafo de execução que o Gradle resolve automaticamente.

Outra componente central é o Gradle Wrapper, considerado a forma padrão de executar builds. O Wrapper garante que todos os utilizadores e ambientes utilizam a mesma versão do Gradle, sem necessidade de instalação manual, assegurando consistência em projetos colaborativos ou pipelines de CI/CD.

Em suma, o Gradle distingue-se pela sua flexibilidade, pela capacidade de extensão através de plugins, pela rapidez (graças a mecanismos como incremental builds) e pela facilidade de integração em processos DevOps. Estas características tornam-no adequado tanto para projetos simples como para aplicações empresariais complexas.



## Build – Projects \& Tasks

No Gradle, o processo de build é estruturado a partir de dois elementos fundamentais: projects e tasks. Estes constituem a base do sistema e determinam a forma como o Gradle organiza, interpreta e executa as operações necessárias para compilar, testar e distribuir uma aplicação.

Um project representa uma unidade lógica dentro do build. Pode corresponder a uma aplicação completa, a uma biblioteca, a um módulo ou a qualquer componente que necessite de ser construído. Cada projeto possui a sua própria configuração — dependências, plugins e definições de tarefas — normalmente especificadas no ficheiro build.gradle.

Um build pode conter apenas um projeto (estrutura monolítica) ou vários subprojetos (estrutura multi-módulo). Quando existem vários módulos, o Gradle gere a relação entre eles através do ficheiro settings.gradle, que define os projetos pertencentes ao build e a sua organização. Esta abordagem modular facilita a reutilização de componentes, simplifica manutenção e permite realizar builds parciais mais eficientes.



As tasks são as unidades de trabalho executadas pelo Gradle. Cada task representa uma ação concreta, como compilar código, processar recursos, executar testes, gerar documentação ou criar artefactos empacotados (JAR, ZIP, etc.). As tasks podem ser definidas manualmente pelo utilizador ou disponibilizadas automaticamente por plugins como o Java Plugin ou o Application Plugin.



Cada task possui duas fases fundamentais:



- Configuration phase — o Gradle interpreta o build script e configura todas as tasks, independentemente de serem executadas.



- Execution phase — o Gradle executa apenas as tasks solicitadas e todas as tarefas das quais estas dependem.



Além disso, uma task pode definir ações prévias e posteriores através dos blocos doFirst e doLast, permitindo ajustar de forma granular o comportamento do build.

## Gradle Wrapper \& JDK Toolchain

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

# 

# Parte 1

A Parte 1 do trabalho teve como principal finalidade proporcionar um primeiro contacto prático com a ferramenta Gradle, permitindo compreender a sua estrutura, funcionamento e capacidade de automatização de tarefas.



## Preparação do projeto no GitHub

A preparação do projeto no GitHub consistiu na criação de uma pasta específica para a Parte 1 do CA2 e na integração da aplicação base fornecida, garantindo a sua organização no repositório do grupo. Para desenvolver as funcionalidades de forma controlada, foram criados branches dedicados a cada tarefa, facilitando o isolamento de alterações e a gestão do código.

Foram também criadas tags para marcar as versões relevantes, permitindo um acompanhamento claro da evolução do projeto. Adicionalmente, assegurou-se que o repositório não incluía ficheiros desnecessários, como o .git da aplicação original, mantendo um histórico limpo e adequado ao trabalho.

Esta preparação inicial permitiu estabelecer uma estrutura organizada e alinhada com boas práticas de versionamento, essencial para o desenvolvimento das restantes etapas da Parte 1.

## Task runClient

Seguindo as instruções presentes no readme.md da aplicação fornecida, procedeu-se à compilação do projeto, à execução do servidor e à abertura de vários clientes através das tasks disponibilizadas. Após iniciar o servidor e ligar diferentes clientes, foi possível experimentar o funcionamento do chat multithreaded, testar a atribuição de nomes únicos e observar a difusão das mensagens entre os utilizadores.


## Task runServer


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

(COLOCAR IMAGEM DO CHAT)


## Teste unitário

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

## Task backupSrcFiles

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


## Task archive (ZIP do backup)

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


## Gradle Wrapper \& JDK Toolchain

O Gradle Wrapper (gradlew) garante que todos os utilizadores do projeto utilizam exatamente a mesma versão do Gradle, sem necessidade de instalação manual na máquina. Isto assegura reprodutibilidade total do build.

O JDK Toolchain garante que o projeto é compilado e executado com a versão correta do Java (JDK 17 neste projeto). Mesmo que existam outras versões instaladas localmente, o Toolchain deteta automaticamente a versão correta e faz o download da mesma se necessário.

```
./gradlew -q javaToolChain
```

Output gerado:

![WrapperToolchain](imagens/WrapperToolchain.png)



O Gradle identifica vários JDKs, mas utiliza apenas o que corresponde ao languageVersion = 17, garantindo consistência do ambiente de build em qualquer máquina.


# ALTERNATIVA

Como alternativa tecnológica ao Gradle, foi selecionada a ferramenta Apache Ant. Ant é um sistema de automação de builds baseado em XML que permite definir e encadear tarefas automatizadas, como compilação, execução de testes, cópia de ficheiros e geração de artefactos. Apesar de ser anterior a Gradle e menos utilizado no ecossistema moderno, continua funcional e totalmente compatível com projetos Java, o que o torna uma opção válida para este assignment.



## Task backupSrcFiles

À semelhança do procedimento realizado em Gradle, foi criada no Ant uma task dedicada à criação de backups do diretório `src`, garantindo a preservação segura do código-fonte. Este target, denominado `backupSrcFiles`, gera automaticamente uma pasta de backup identificada por um timestamp, evitando a sobrescrição de versões anteriores e permitindo manter um histórico organizado das diferentes iterações do projeto.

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


Após a execução, é criada automaticamente uma nova pasta de backup contendo todos os ficheiros presentes no diretório `src`, confirmando que a task funciona como esperado.

![backup_tree_Ant](imagens/backup_tree_Ant.png)



## Task ZIP Archive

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

## Gradle Wrapper & JDK Toolchain

Ao contrário do Gradle, o Ant não disponibiliza um mecanismo equivalente ao Wrapper nem ao JDK Toolchain.

Enquanto o Gradle é capaz de descarregar automaticamente a versão correta do Gradle e do JDK e aplicá-las no projeto, garantindo que todos os utilizadores trabalham num ambiente de build idêntico e reprodutível, o Ant não oferece essa funcionalidade.



No Ant, é necessário que o programador instale manualmente a versão correta do JDK, instale manualmente a versão correta do Ant e configure corretamente as variáveis de ambiente em cada máquina onde o projeto será executado.



Isto significa que, por padrão, o Ant não garante reprodutibilidade do ambiente de build. A consistência entre máquinas depende exclusivamente da configuração manual feita pelos utilizadores. Consequentemente, pequenas diferenças de versão ou configuração podem originar comportamentos diferentes durante a compilação ou execução do projeto — algo que o Gradle evita.














