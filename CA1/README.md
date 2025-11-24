# Secção 1 - Implementação GitHub

Nesta primeira parte do trabalho, foi utilizado o sistema de controlo de versões Git, seguindo as guidelines fornecidas.

O objetivo foi criar um repositório GitHub para o grupo, configurar a estrutura inicial do projeto e desenvolver uma nova funcionalidade sobre o servidor/cliente TCP Echo.

---

## Parte 1 - Main branch

### 1. Criação do repositório GitHub 

Criou-se um novo repositorio privado com o nome devops2526-<1252002\_1251997>, que foi posteriormente clonado com o comando:

`git clone https://github.com/devops2526-1252002-12519977/devops2526-1252002-1251997.git`

Adicionalmente, criaram-se vários issues, de forma a estruturar as tarefas a desenvolver e organizar a sua distribuição pelos elementos do grupo.

---

### 2. Criação .gitignore

Antes de colocar ficheiros no repositório, criou-se o ficheiro .gitignore que define padrões de ficheiros e diretórios que não devem ser monitorizados pelo sistema de controlo de versões. Este ficheiro foi colocado na base do repositório (recorrendo a add, commit e push).

---

### 3. Criação Pasta CA1

Criou-se diretório CA1 localmente. O código do servidor e cliente TCP Echo (código base) foi inserido dentro do diretório criado. Posteriormente, fez-se commit para o repositório remoto:

`git add .`

`git commit -m "Adicao código base (TCP_ECHO)"`

`git push`

----

### 4. Marcar a Primeira Versão do Projeto

Depois de adicionar o código original, marcou-se essa versão como: **1.1.0**

`git tag -a 1.1.0`

`git push origin 1.1.0`

As versões seguintes foram também devidamente identificadas com tags representativas dos incrementos realizados.

---


### 5. Nova Funcionalidade Implementada

O cliente envia uma string de comprimento arbitrário.

O servidor processa a string aplicando os seguintes transformações:

* inversão da ordem dos caracteres;
* inversão da capitalização (maiúsculas ↔ minúsculas);
* contagem do número total de caracteres minúsculos após transformação.



O servidor devolve ao cliente a string transformada e a contagem.



O desenvolvimento foi implementado e registado com commits incrementais:

`git add .`

`git commit -m "Funcionalidade Adicionada: Capitalizacao Invertida"`

`git add .`

`git commit -m "Funcionalidades adicionadas: inversao do input e contagem de letras minusculas no output"`

`git push`




---


### 6. Análise do Histórico

Para obter uma versão mais completa do histórico de alterações, utiliza-se:

`git log`

```
commit 0d526c578a8f3a2fdaf2115fc6829181830c20a1 (HEAD -> main, origin/main, origin/HEAD)
Author: Rafaela <1252002@isep.ipp.pt>
Date:   Thu Nov 13 15:57:56 2025 +0000

    Funcionalidades adicionadas: inversao do input e contagem de letras minusculas no output

commit a12bbbfa2498a34644ae9d968d28e8679f6bcedc
Author: Ines Giesteira <1251997@isep.ipp.pt>
Date:   Thu Nov 13 16:30:48 2025 +0000

    Revert "Funcionalidades adicionadas: inversao do input e contagem de letras minusculas no output"

    This reverts commit 9b77bdc2ffbb6e756f2727e9bd1b7e3e36c69988.

commit 9b77bdc2ffbb6e756f2727e9bd1b7e3e36c69988 (tag: v1.1.2, tag: v.1.1.2, tag: push, tag: ca1-part1)
Author: Rafaela <1252002@isep.ipp.pt>
Date:   Thu Nov 13 15:57:56 2025 +0000

    Funcionalidades adicionadas: inversao do input e contagem de letras minusculas no output

commit 67fb895c0c76866942427162c3c93a1d7b4919a2 (tag: v1.1.1)
Author: Ines Giesteira <1251997@isep.ipp.pt>
Date:   Thu Nov 13 15:36:44 2025 +0000

    Funcionalidade Adicionada: Capitalizacao Invertida

commit 3320d8d7969aa56ef3b6eea581f8dd99e85e47c6 (tag: 1.1.0)
Author: Ines Giesteira <1251997@isep.ipp.pt>
Date:   Thu Nov 13 14:01:17 2025 +0000

    Adicao codigo base (TCP Echo)

commit df28a6ae0e808136086948363181a3f288a536d7
Author: rafaelar27 <1252002@isep.ipp.pt>
Date:   Thu Nov 13 13:59:37 2025 +0000

    Delete tcp_echo directory (wrongfully commited)

commit 4b523e3d7b84d9f04de41ff47dc53d64cfd95819
Author: inesgiesteira <1251997@isep.ipp.pt>
```

Para permitir a visualização de branches e merges (neste caso apenas temos o branch main), podemos utilizar:

`git log --graph`


```
* commit 0d526c578a8f3a2fdaf2115fc6829181830c20a1 (HEAD -> main, origin/main, origin/HEAD)
| Author: Rafaela <1252002@isep.ipp.pt>
| Date:   Thu Nov 13 15:57:56 2025 +0000
|
|     Funcionalidades adicionadas: inversao do input e contagem de letras minusculas no output
|
* commit a12bbbfa2498a34644ae9d968d28e8679f6bcedc
| Author: Ines Giesteira <1251997@isep.ipp.pt>
| Date:   Thu Nov 13 16:30:48 2025 +0000
|
|     Revert "Funcionalidades adicionadas: inversao do input e contagem de letras minusculas no output"
|
|     This reverts commit 9b77bdc2ffbb6e756f2727e9bd1b7e3e36c69988.
|
* commit 9b77bdc2ffbb6e756f2727e9bd1b7e3e36c69988 (tag: v1.1.2, tag: v.1.1.2, tag: push, tag: ca1-part1)
| Author: Rafaela <1252002@isep.ipp.pt>
| Date:   Thu Nov 13 15:57:56 2025 +0000
|
|     Funcionalidades adicionadas: inversao do input e contagem de letras minusculas no output
|
* commit 67fb895c0c76866942427162c3c93a1d7b4919a2 (tag: v1.1.1)
| Author: Ines Giesteira <1251997@isep.ipp.pt>
| Date:   Thu Nov 13 15:36:44 2025 +0000
|
|     Funcionalidade Adicionada: Capitalizacao Invertida
|
* commit 3320d8d7969aa56ef3b6eea581f8dd99e85e47c6 (tag: 1.1.0)
| Author: Ines Giesteira <1251997@isep.ipp.pt>
| Date:   Thu Nov 13 14:01:17 2025 +0000
|
|     Adicao codigo base (TCP Echo)
|
* commit df28a6ae0e808136086948363181a3f288a536d7
| Author: rafaelar27 <1252002@isep.ipp.pt>
| Date:   Thu Nov 13 13:59:37 2025 +0000
|
|     Delete tcp_echo directory (wrongfully commited)
|
* commit 4b523e3d7b84d9f04de41ff47dc53d64cfd95819
| Author: inesgiesteira <1251997@isep.ipp.pt>

```

Se quisermos visualizar uma versão mais simplificada, que apenas devolve o hash do commit e a sua mensagem: 

`git log --oneline`

```
67fb895 (HEAD -> main, tag: v1.1.1) Funcionalidade Adicionada: Capitalizacao Invertida

3320d8d (tag: 1.1.0) Adicao codigo base (TCP Echo)

df28a6a Delete tcp\_echo directory (wrongfully commited)

4b523e3 Delete CA1/tcp\_echo directory

97a9cd7 Adicao codigo base (TCP\_ECHO)

316ef37 Adicao codigo base (TCP\_ECHO)

79ead2c Adição do ficheiro gitignore à base do repositório

6b9e51b Delete README.md

8675d88 Create README.md

7af3bd3 Initial commit
```




Se preferirmos obter uma versão semelhante ao `git log --oneline`, mas com inclusão dos contribuidores e datas:

`git log --pretty=format:"%h | %an | %ad | %s"`

```
67fb895 | Ines Giesteira | Thu Nov 13 15:36:44 2025 +0000 |Funcionalidade Adicionada: Capitalizacao Invertida

3320d8d | Ines Giesteira | Thu Nov 13 14:01:17 2025 +0000 |Adicao codigo base (TCP Echo)

df28a6a | rafaelar27 | Thu Nov 13 13:59:37 2025 +0000 |Delete tcp\_echo directory (wrongfully commited)

4b523e3 | inesgiesteira | Thu Nov 13 13:58:58 2025 +0000 |Delete CA1/tcp\_echo directory

97a9cd7 | Ines Giesteira | Thu Nov 13 13:53:26 2025 +0000 |Adicao codigo base (TCP\_ECHO)

316ef37 | Ines Giesteira | Thu Nov 13 13:50:24 2025 +0000 |Adicao codigo base (TCP\_ECHO)

79ead2c | Rafaela | Thu Nov 13 11:49:02 2025 +0000 |Adição do ficheiro gitignore à base do repositório

6b9e51b | rafaelar27 | Wed Nov 12 16:55:47 2025 +0000 |Delete README.md

8675d88 | rafaelar27 | Wed Nov 12 16:52:04 2025 +0000 |Create README.md

7af3bd3 | rafaelar27 | Wed Nov 12 16:37:27 2025 +0000 |Initial commit

```


---
### 7. Reverter alterações

O comando `git revert` permite reverter commits anteriores.

`git revert v1.1.2`

```
\[main a12bbbf] Revert "Funcionalidades adicionadas: inversao do input e contagem de letras minusculas no output"

 1 file changed, 4 insertions(+), 23 deletions(-)
```


---
### 8. Análise da Atividade do Repositório

A default branch pode ser identificada através do comando:

`git remote show origin | grep "HEAD"`

Este comando devolve:

```
HEAD branch: main
```

Para verificar quando foi feito o último commit:

`git log -1`

Este comando devolve:

```
commit 9b77bdc2ffbb6e756f2727e9bd1b7e3e36c69988 (HEAD -> main, tag: v1.1.2, tag: v.1.1.2, tag: push, origin/main, origin/HEAD)
Author: Rafaela 1252002@isep.ipp.pt{.email}

Date: Thu Nov 13 15:57:56 2025 +0000

Funcionalidades adicionadas: inversao do input e contagem de letras minusculas no output

```

Desta forma, podemos identificar a **data e hora do último commit**.

---

Para contabilizar o **número de contribuidores para o repositório**:

`git shortlog -s | wc -l`

Este comando devolve a contagem dos contribuidores.

---

### 9. Adição da ultima tag

Para sinalizar a finalização das tarefas, adicionou-se uma última tag:

`git tag ca1-part1`

`git push origin ca1-part1`

---

## Part 2 - Criação de branches

### 10. Criação da feature branch cool-devops

A partir da branch principal (main), criou-se uma nova branch para o desenvolvimento da nova funcionalidade:

`git branch cool-devops`

`git switch cool-devops` (O HEAD passa a apontar para a branch cool-devops, permitindo desenvolvimento isolado da main)

---
### 11. Branch tracking
Foi criada localmente uma tracking branch que rastreia a branch remota origin/cool-devops:

`git switch -c test-track-cool-devops origin/cool-devops`

Para visualizar todas as branches locais e respetivas tracking branches: 

`git branch -vv`

Resultado observado:

```
  cool-devops            58871f1 [origin/cool-devops] Adição versão final código corrigido na cool-devops branch
  main                   e7a9090 [origin/main] Resolução de conflito entre a main branch e a feature-conflict branch
* test-track-cool-devops 58871f1 [origin/cool-devops] Adição versão final código corrigido na cool-devops branch
```

---
### 12. Implementação da nova feature

Após o desenvolvimento da feature:

`git add .`

`git commit -m "Implementação da nova funcionalidade na branch cool-devops"`

---

### 13. Envio de branch criada para o GitHub 

Envio da nova branch para o repositório remoto:

`git push origin cool-devops`

---
### 14. Merge da feature branch na main
Após validação do código presente na branch cool-devops, a integração na main branch foi realizada:

`git switch main` 

`git pull` (Certificar que o main está atualizado)

`git merge cool-devops`

Após o merge, a branch integrada foi disponibilizada remotamente com:
`git push`

Os restantes elementos do grupo devem sincronizar a sua cópia local:

`git pull`



---
### 15. Criação e resolução de conflito (local)
Para estudar conflitos em Git, foi criada uma branch propositadamente para esse fim:
* Criamos a branch feature-conflict `git branch feature-conflict`;
* Alterou-se o HEAD para a branch recém-criada `git switch feature-conflict`;
* Modificou-se o código do ficheiro TCPEchoServer.java e efetuou-se add e commit da alteração `git add .` e `git commit -m "Criação da feature-conflict branch e altera ção do ficheiro TCPEchoServer"`;
* Alterou-se novamente o HEAD para a main branch `git switch main`;
* Modificou-se o código do ficheiro TCPEchoServer.java de forma diferente e efetuou-se add e commit da alteração `git add .` e `git commit -m "Alteração do TCPEchoServer na main branch para criar conflito`;
* Por fim, efetuou-se merge da main branch com a feature-conflict `git merge feature-conflict`, o que, naturalmente, resultou num conflito local entre 2 commits;
* De forma a identificar o conflito foi utilizado o comando `cat TCPEchoServer.java`, o que permitiu visualizar exatamente o local do código em que existia conflito;
```
<<<<<<< HEAD
            System.out.println("The server is up and running on port: " + port);
=======
            System.out.println("Server successfully started and is listening on port: " + port);
>>>>>>> feature_conflict
```
* Editou-se o ficheiro de forma a resolver o conflito;
* Após a resolução do conflito, utilizou-se o comando `git add .`, `git commit -m "Resolução de conflito entre a main ranch e a feature-conflict branch"` e `git push` para manter a versão pretendida na main branch do repositório remoto;
* Por fim, a feature branch foi eliminada localmente:`git branch -d feature-conflict`.


---
### 16. Conflito em colaboração (entre duas pessoas)
Para simular um conflito de colaboração em ambiente real.
Cada elemento do grupo criou uma branch própria a partir da main:

`git switch -c Feature-Conflict_Ines`

`git switch -c Feature-Conflict_Rafaela`

Nota: Não é boa prática utilizar nomes de pessoas nas branches, mas isso foi feito propositadamente para o exercício, com o objetivo de tornar a origem do conflito mais clara.

Ambas as branches alteraram a mesma secção do arquivo TCPEchoServer.java. 
Após concluídas as alterações e realizados os respetivos commits individuais, ambas as branches foram integradas sequencialmente na main.
No momento da integração da segunda branch, o Git detetou que o mesmo segmento de código tinha sido modificado de forma incompatível:

```
Auto-merging CA1/tcp_echo/TCPEchoServer.java
CONFLICT (content): Merge conflict in CA1/tcp_echo/TCPEchoServer.java
Automatic merge failed; fix conflicts and then commit the result.
```
Depois da resolução manual do conflito, o merge foi finalizado.
O histórico pode ser visualizado com:
`git log --graph`

```
*   commit 13c910b96c347681ca6562bc2fe927725ff88126 (HEAD -> main, origin/main, origin/HEAD)
    |\  Merge: fb57a85 fde97fb
    | | Author: Ines Giesteira <1251997@isep.ipp.pt>
    | | Date:   Thu Nov 20 16:36:29 2025 +0000
    | |
    | |     Resolução conflito de colaboração
    | |
    | * commit fde97fbb388f960a453192ffb566da7caab0e74d (origin/Feature_Conflict_Ines)
    | | Author: Ines Giesteira <1251997@isep.ipp.pt>
    | | Date:   Thu Nov 20 16:29:45 2025 +0000
    | |
    | |     Alteração do ficheiro TCPEchoServer na feature_conflict_ines de forma a simular um conflito em colaboração
    | |
* | commit fb57a85a92ba38fcd31c69a514347d939a072100 (origin/Feature-Conflict_Rafaela, Feature-Conflict_Rafaela)
  |/  Author: Rafaela <1252002@isep.ipp.pt>
  |   Date:   Thu Nov 20 16:31:15 2025 +0000
  |
  |       Alteração código para testar conflito em colaboração
  |
```

Apesar de ser uma boa prática eliminar as branches criadas neste ponto após serem utilizadas para a adição de novas funcionalidades e ser feito o merge com o main branch, optámos por não as eliminar, tendo em conta o âmbito do projeto. 


---

### 17. Adição tag final da parte 2

Depois de garantida a estabilidade da main branch com todas as funcionalidades integradas:

`git tag -a ca1-part2 -m "Fim da parte 2 do trabalho CA1"`

`git push origin ca1-part2`

---
# Secção 2- Alternativas de implementação

Durante a realização do trabalho, procurámos explorar alternativas ao Git. Uma vez que este é atualmente o sistema de controlo de versões predominante, tanto em contexto académico como profissional, a pesquisa por alternativas revelou-se mais desafiante do que inicialmente previsto, sobretudo porque muitas das alternativas possuem opções de hosting grátis bastante limitadas. Esse fator acabou por condicionar significativamente a escolha da ferramenta a utilizar.

Entre as opções analisadas, optámos pelo Subversion (SVN), recorrendo ao serviço de hosting Assembla. Apesar de ser uma solução paga — razão pela qual utilizámos apenas o período experimental — o Assembla revelou-se uma das poucas plataformas capazes de fornecer suporte completo ao Subversion de forma simples e estável. Assim, a escolha desta tecnologia acabou por surgir não apenas pela necessidade de explorar uma alternativa ao Git, mas também pela disponibilidade prática de ferramentas que permitissem a sua implementação. Importa referir que o Subversion é hoje considerado uma tecnologia legacy, ainda utilizada em alguns sistemas empresariais, mas que foi gradualmente substituída pelo Git devido às suas limitações em termos de flexibilidade e modelo centralizado.

Para além do Git e do Subversion, existem outros sistemas de controlo de versões que, embora menos populares atualmente, tiveram relevância histórica ou permanecem ativos em contextos específicos. Entre eles destacam-se o Mercurial, o CVS, o Perforce e o Bazaar. Apesar de não terem alcançado a mesma adoção massiva do Git, a sua existência demonstra a diversidade de abordagens ao controlo de versões e a evolução progressiva que conduziu às soluções utilizadas atualmente.


---
# Secção 3- Implementação SVN

O projeto foi desenvolvido utilizando SVN (Subversion) para controlo de versões. 

**Comparação Git vs Subversion (SVN)**


|                                       | Git                                                                | SVN                                                                                          |
|---------------------------------------|--------------------------------------------------------------------|----------------------------------------------------------------------------------------------|
| **Visão geral**                       | Tecnologia mais complexa, mas mais flexível e amplamente utilizada | Tecnologia simples, mas antiga e com pouca cobertura de serviços de hosting                  |
| **Armazenamento das alterações**      | Snapshot do estado do ficheiro                                     | Armazenamento das diferenças                                                                 |
| **Esquema de numeração de versões**   | Atribuição de um hash único para cada commit                       | Atribuição ordenada de números a cada alteração dentro do mesmo repositório (r1, r2, r3,...) |
| **Acesso ao histórico de alterações** | Possibilidade de ver todo o histórico                              | Apenas está disponível a versão atual                                                        |
| **Conexão ao servidor**               | Permite trabalhar offline                                          | Implica estar ligado ao servidor                                                             |
| **Branches**                          | São "pointers" que identificam os commits                          | Não existe propriamente conceito de "branch", mas podem considerar-se os próprios diretórios |


**Principais comandos**

| Ação | Git | SVN                                        |
|------|-----|--------------------------------------------|
| **Clonar repositório** | `git clone` | `svn checkout`                             |
| **Atualizar** | `git pull` | `svn update`                               |
| **Guardar alterações** | `git add` + `git commit` | `svn commit` (`svn add` não é obrigatório) |
| **Carregar alterações para o repositório** | `git push` | (automaticamente aquando do commit)        |
| **Ver histórico** | `git log` | `svn log`                                  |
| **Ver alterações** | `git status` | `svn status`                               |
| **Reverter alterações** | `git revert` | `svn revert`                               |

---

## Parte 1 - Trunk (main)

### 1. Instalação do Subversion 

Para instalar o Subversion, introduzimos no terminal:

`sudo apt install subversion`

---

### 2. Checkout do repositório

Na plataforma do Assembla, criámos um novo repositório associado ao sistema do Subversion e fizemos clone com o seguinte comando:

`svn checkout https://eu-subversion.assembla.com/svn/1251997^devops2526-1252002\_1251997.devops2526-1252002\_1251997/`



O comando `svn checkout` tem efeito semelhante ao git clone, com a diferença de que o SVN não cria um repositório completo local — o trabalho permanece dependente do servidor, enquanto o Git descarrega todo o histórico e permite trabalho totalmente offline.



---

### 3. Configuração do svn:ignore

Tal como no Git, foi necessário incluir um ficheiro que permitisse ao sistema identificar os ficheiros a ignorar.

`svn propedit --editor-cmd nano svn:ignore .`


Conteúdo utilizado no svn:ignore:

```
\# Build / compilação

out

target

build

bin

\*.class

\*.war

\*.jar



\# Logs

\*.log



\# Sistema operativo Linux

\*~

.Trash-\*

.directory



\# IntelliJ

.idea

\*.iml
```


Commit das alterações:

`svn commit -m` "Adição svn:ignore no local correto"



O SVN utiliza svn:ignore como propriedade da pasta, enquanto que o Git utiliza .gitignore, um ficheiro local versionado.

No Git, o mesmo ignore funciona para todos os colaboradores — em SVN cada diretório tem o seu ignore próprio


---
### 4. Adição do projeto tcp_echo à pasta CA1 e criação da tag inicial

Após copiar o projeto para trunk/CA1, fez-se commit do código base e atribuiu-se a primeira tag:

`svn add tcp\_echo`

`svn commit -m "Adição do projeto base"`


`svn copy trunk tags/v1.1.0`

`svn commit -m "Criação tag v1.1.0"`



Os comandos `svn add` e `git add` são semelhantes.

No entanto, `svn commit` envia diretamente para o servidor, enquanto no Git, o `git commit` grava apenas localmente, sendo necessário `git push` para subir ao servidor.

Relativamente ao comando que permite atualizar a versão local para a mais recente no repositório, no SVN utiliza-se:

`svn update`

```
A   tags/v1.1.0
A   tags/v1.1.0/CA1
A   tags/v1.1.0/CA1/tcp_echo
A   tags/v1.1.0/CA1/tcp_echo/TCPEchoClient.java
A   tags/v1.1.0/CA1/tcp_echo/TCPEchoServer.java
D   trunk/CA1/tcp_echo
A   trunk/CA1/tcp_echo
A   trunk/CA1/tcp_echo/TCPEchoClient.java
A   trunk/CA1/tcp_echo/TCPEchoServer.java
Updated to revision 13.
```



---
### 5. Implementação das funcionalidades

A implementação das funcionalidades decorreu de forma muito semelhante ao Git, tendo sido desenvolvidos métodos para:
    
* inverter a ordem dos caracteres introduzidos pelo cliente;
* inverter a capitalização;
* contabilizar o número de caracteres minúsculos após a inversão da capitalização.

Neste caso, e tendo em vista a repetição do trabalho realizado em Git, a implementação destas funcionalidades foi introduzida com apenas um commit:

`svn commit -m "Alteração do código base: novas funcionalidades (reverter input, reverter capitalização, contagem letras minúsculas)" TCPEchoServer.java`

```
Sending     TCPEchoServer.java
Transmitting file data .done
Committing transaction...
Commited revision 14.
```

Após este commit, adicionou-se a tag respetiva:

`svn copy trunk tags/v1.2.0`

`svn commit -m "Criação tag v1.2.0 no seguimento da alteração do código"`


---

### 6. Análise do Histórico

De forma a vizualizar os commits efetuados:

`svn log`

```
------------------------------------------------------------------------
r15 | rafaelar27 | 2025-11-14 17:53:56 +0000 (Fri, 14 Nov 2025) | 1 line

Criação tag v1.2.0 no seguimento da alteração do código
------------------------------------------------------------------------
r14 | rafaelar27 | 2025-11-14 17:31:46 +0000 (Fri, 14 Nov 2025) | 1 line

Alteração do código base: novas funcionalidades (reverter input, reverter capitalização, contagem letras minúsculas)
------------------------------------------------------------------------
r13 | inesgiesteira321 | 2025-11-14 16:23:11 +0000 (Fri, 14 Nov 2025) | 1 line

Criação tag v1.1.0
------------------------------------------------------------------------
r12 | inesgiesteira321 | 2025-11-14 16:14:18 +0000 (Fri, 14 Nov 2025) | 1 line

Adição código base corretamente
------------------------------------------------------------------------
r11 | inesgiesteira321 | 2025-11-14 16:05:33 +0000 (Fri, 14 Nov 2025) | 1 line

Adição svn:ignore no local correto
------------------------------------------------------------------------
r10 | inesgiesteira321 | 2025-11-14 16:03:33 +0000 (Fri, 14 Nov 2025) | 1 line

Adição pasta tcp_echo
------------------------------------------------------------------------
r9 | inesgiesteira321 | 2025-11-14 15:59:37 +0000 (Fri, 14 Nov 2025) | 1 line

Remoção restante código base
------------------------------------------------------------------------
r8 | inesgiesteira321 | 2025-11-14 15:55:13 +0000 (Fri, 14 Nov 2025) | 1 line

Remover código base para correção
------------------------------------------------------------------------
r7 | inesgiesteira321 | 2025-11-14 15:17:49 +0000 (Fri, 14 Nov 2025) | 1 line

Adição do projeto base
------------------------------------------------------------------------
r6 | inesgiesteira321 | 2025-11-14 13:36:14 +0000 (Fri, 14 Nov 2025) | 1 line

Adição svn:ignore no local correto
------------------------------------------------------------------------
r5 | inesgiesteira321 | 2025-11-14 13:23:35 +0000 (Fri, 14 Nov 2025) | 1 line

Remoção da pasta CA1 da root do repositório
------------------------------------------------------------------------
r4 | inesgiesteira321 | 2025-11-14 13:21:34 +0000 (Fri, 14 Nov 2025) | 1 line

Adicao pasta CA1 à trunk
------------------------------------------------------------------------
r3 | inesgiesteira321 | 2025-11-14 13:09:36 +0000 (Fri, 14 Nov 2025) | 1 line

Adicao da lista de ficheiros ignorados
------------------------------------------------------------------------
r2 | inesgiesteira321 | 2025-11-14 12:48:59 +0000 (Fri, 14 Nov 2025) | 1 line

Create directory /CA1
------------------------------------------------------------------------
r1 | www-data | 2025-11-14 12:32:05 +0000 (Fri, 14 Nov 2025) | 1 line

Automatically created readme.textile and /trunk, /branches, /tags directories. We recommend you to put all your code there.
------------------------------------------------------------------------
```
Este comando devolve a lista completa das revisões efetuadas, com contribuidor, data e hora, bem como a mensagem do commit.

É também possível receber uma versão mais simplificada do histórico, semelhante à obtida com `git log --oneline`

`svn log -q`

```
------------------------------------------------------------------------
r15 | rafaelar27 | 2025-11-14 17:53:56 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r14 | rafaelar27 | 2025-11-14 17:31:46 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r13 | inesgiesteira321 | 2025-11-14 16:23:11 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r12 | inesgiesteira321 | 2025-11-14 16:14:18 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r11 | inesgiesteira321 | 2025-11-14 16:05:33 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r10 | inesgiesteira321 | 2025-11-14 16:03:33 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r9 | inesgiesteira321 | 2025-11-14 15:59:37 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r8 | inesgiesteira321 | 2025-11-14 15:55:13 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r7 | inesgiesteira321 | 2025-11-14 15:17:49 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r6 | inesgiesteira321 | 2025-11-14 13:36:14 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r5 | inesgiesteira321 | 2025-11-14 13:23:35 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r4 | inesgiesteira321 | 2025-11-14 13:21:34 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r3 | inesgiesteira321 | 2025-11-14 13:09:36 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r2 | inesgiesteira321 | 2025-11-14 12:48:59 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
r1 | www-data | 2025-11-14 12:32:05 +0000 (Fri, 14 Nov 2025)
------------------------------------------------------------------------
```
---

### 7. Reverter alterações

Foi criado um ficheiro de texto para testar os comandos que permitem reverter alterações:

`echo "ficheiro de teste" > ficheiro.txt`

De seguida, fez-se commit do ficheiro criado:

`svn add ficheiro.txt`

`svn commit -m "Adição de ficheiro de teste" ficheiro.txt`

Para reverter o commit realizado (neste caso era a revisão 16) e aplicar esta alteração no diretório atual ("."), utilizou-se:

`svn merge -c -16 .` 

```
--- Reverse-merging r16 into '.':
D   ficheiro.txt
--- Recording mergeinfo for reverse merge of r16 into '.':
U   .
--- Eliding mergeinfo from '.':
U   .
```

E, de seguida para introduzir esta alteração no repositório:

`svn commit -m "Reversão da revisão nº16"`

```
Deleting    ficheiro.txt
Committing transaction...
Committed revision 17.
```
Desta forma, é introduzida uma nova revisão, que indica a reversão da revisão anterior.

--- 

### 8. Análise da Atividade do Repositório

Para visualizar apenas o último commit realizado na trunk, apresentando a respetiva revisão, autor, data e mensagem de commit:

`svn log trunk -l 1` 

```
r17 | rafaelar27 | 2025-11-14 18:13:54 +0000 (Fri, 14 Nov 2025) | 1 line

Reversão da revisão nº16
```

---

Para obter uma lista de todos os contribuidores do repositório:

`svn log | grep '^r' | awk -F'|' '{print $2}' | sort -u` 
```
inesgiesteira321
rafaelar27
www-data
```



--- 

### 9. Adição da ultima tag

Mais uma vez, assim que se finalizaram as tarefas propostas, foi incluída a tag respetiva:

`svn copy trunk tags/ca1-part1`

`svn commit -m "Tag Final CA1-PART1"`


## PARTE 2 - Criação de branches

### 10. Criação da branch cool-devops

Para desenvolver a nova funcionalidade de forma isolada do trunk, foi criada a branch cool-devops:

`svn copy https://eu-subversion.assembla.com/svn/1251997%5Edevops2526-1252002_1251997.devops2526-1252002_1251997/trunk/ https://eu-subversion.assembla/.com/svn/1251997^devops2526-1252002_1251997.devops2526-1252002_1251997/branches/cool-devops`

Com a branch criada e atualizada, os ficheiros contendo a nova funcionalidade foram adicionados à pasta tcp_echo dentro da branch cool-devops. Após a implementação, foi realizado o respetivo svn commit, garantindo que as alterações ficassem registadas no repositório remoto.

`svn commit -m "Adição de nova funcionalidade ao código base na cool-devops branch"`

Depois, foi feito svn update para sincronizar o working directory:

`svn update`

```
A    branches/cool-devops
A    branches/cool-devops/CA1
A    branches/cool-devops/CA1/tcp_echo
A    branches/cool-devops/CA1/tcp_echo/TCPEchoClient.java
A    branches/cool-devops/CA1/tcp_echo/TCPEchoServer.java
A    tags/ca1-part1
A    tags/ca1-part1/CA1
A    tags/ca1-part1/CA1/tcp_echo
A    tags/ca1-part1/CA1/tcp_echo/TCPEchoClient.java
A    tags/ca1-part1/CA1/tcp_echo/TCPEchoServer.java
Updated to revision 21.
```

### 11. Integração da cool-devops no trunk (merge) 

Foi adicionado o código com a nova funcionalidade na branch cool-devops
De seguida, foi efetuada a merge, a partir do diretório trunk:

`svn switch https://eu-subversion.assembla.com/svn/1251997^devops2526-1252002_1251997.devops2526-1252002_1251997/trunk`

`svn merge https://eu-subversion.assembla.com/svn/1251997%5Edevops2526-1252002_1251997.devops2526-1252002_1251997/branches/cool-devops`

`svn commit -m "Merge da cool-branch na main branch"`

O merge foi aplicado com sucesso e registado através de um commit, garantindo que o trunk passou a incorporar a funcionalidade de forma estável.

### 12. Criação da tag v1.3.0

Para marcar o estado estável da aplicação após o merge, foi criada uma tag seguindo a convenção de versionamento:

`svn copy https://eu-subversion.assembla.com/svn/1251997^devops2526-1252002_1251997.devops2526-1252002_1251997/trunk          https://eu-subversion.assem
bla.com/svn/1251997^devops2526-1252002_1251997.devops2526-1252002_1251997/tags/v1.3.0`

### 13. Criação conflito de merge

Para demonstrar a capacidade de gestão de conflitos no SVN, foi criada uma nova branch especificamente para esse propósito:

`svn copy https://eu-subversion.assembla.com/svn/1251997%5Edevops2526-1252002_1251997.devops2526-1252002_1251997/trunk https://eu-subversion.assembla.com/svn/1251997%5Edevops2526-1252002_1251997.devops2526-1252002_1251997/branches/feature-conflict`


```
A    branches/feature-conflict

A    branches/feature-conflict/CA1

A    branches/feature-conflict/CA1/tcp_echo

A    branches/feature-conflict/CA1/tcp_echo/TCPEchoClient.java

A    branches/feature-conflict/CA1/tcp_echo/TCPEchoServer.java
Updated to revision 25.
```

Na branch feature-conflict, foi alterada uma linha no ficheiro TCPEchoClient.java e feito svn commit.

`svn commit -m "Alteração de código na branch feature-conflict para criação de conflito`

No trunk, a mesma linha do mesmo ficheiro foi alterada de forma diferente, seguida de outro svn commit.

`svn commit -m "Alteração código na branch trunk para criação de conflito"`

Efetuou-se merge:

`svn merge https://eu-subversion.assembla.com/svn/1251997%5Edevops2526-1252002_1251997.devops2526-1252002_1251997/branches/feature-con
flict`

O SVN detetou conflito, apresentando:

```
--- Merging r25 through r27 into '.':

C    CA1/tcp_echo/TCPEchoClient.java

--- Recording mergeinfo for merge of r25 through r27 into '.':
 U   .
Summary of conflicts:
  Text conflicts: 1
Merge conflict discovered in file 'CA1/tcp_echo/TCPEchoClient.java'.
Select: (p) Postpone, (df) Show diff, (e) Edit file, (m) Merge,
        (s) Show all options:
pus df (show diff) e devolveu isto:
--- CA1/tcp_echo/TCPEchoClient.java.working     - MINE
+++ CA1/tcp_echo/TCPEchoClient.java     - MERGED
@@ -47,7 +47,13 @@
                 new BufferedReader(
                     new InputStreamReader(System.in));

+<<<<<<< .working
             System.out.println("Enter the data you want to send to the server. Hit CTRL+C when ready to exit");
+||| .merge-left.r24
+            System.out.println("Enter data to send to the server. CTRL+C to exit");
+=======
+            System.out.println("Enter the data you wish to send to the server. Press CTRL+C to exit");
+>>>>>>> .merge-right.r27
             String userInput;
             while ((userInput = stdIn.readLine()) != null) {
                 out.println(userInput);

```

De forma a resolver o conflito, o ficheiro foi editado manualmente, mantendo apenas a versão pretendida.

Após a resolução, para indicar que o conflito tinha sido resolvido, utilizou-se o comando:

`svn resolved TCPEchoClient.java`

Resultados obtidos:

```
Resolved conflicted state of 'TCPEchoClient.java'
```

No fim, efetuou-se merge:

`svn merge https://eu-subversion.assembla.com/svn/1251997%5Edevops2526-1252002_1251997.devops2526-1252002_1251997/branches/feature-conflict`

Após a resolução, o merge foi finalizado com sucesso.

### 14. Listagem das branches existentes no repositório

Ao contrário do Git, o Subversion não possui o conceito de branches remotas e branches locais.
Em SVN, as branches são simplesmente diretórios do repositório remoto (por exemplo, /branches/cool-devops).
A working copy existente na máquina do utilizador é apenas uma cópia local desse diretório, e não uma branch local independente como no Git. Assim, quando se lista ^/branches, estamos a consultar diretamente as branches existentes no servidor do repositório.

`svn list ^/branches`

Resultado obtido:
```
cool-devops/
feature-conflict/
```

### 15. Criação da tag final da parte 2

Para marcar o fim da implementação da Parte 2, foi criada a tag ca1-part2:

`svn copy
 https://eu-subversion.assembla.com/svn/1251997%5Edevops2526-1252002_1251997.devops2526-1252002_1251997/trunk  https://eu-subversion.assembla.com/svn/1251997%5Edevops2526-1252002_1251997.devops2526-1252002_1251997/tags/ca1-part2`


## Avaliação

Ambos os membros da equipa consideram ter contribuído de forma equilibrada para o projeto, desse modo, autoavaliamo-nos em 50%, refletindo uma divisão justa do trabalho e do empenho ao longo de todas as fases do desenvolvimento.




        






