# CA3

## Índice
[Parte1](#parte-1)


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

