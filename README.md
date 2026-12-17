# TP3 — Linux, serviços e containers

O projeto usa uma única imagem Ubuntu para os exercícios. O `systemd` é o
processo principal do container e o terminal Bash é aberto com `docker exec`.
Os arquivos de texto ficam na raiz do projeto.

## Iniciar o ambiente

Abra o Docker Desktop e entre na pasta deste projeto.
Execute:

```bash
docker build -t tp3-linux:local .
docker run -d -t --name tp3-linux --privileged --cgroupns=private --tmpfs /run --tmpfs /run/lock tp3-linux:local
docker exec -it tp3-linux bash
```

O último comando abre um terminal dentro do container. O modo `--privileged`,
autorizado para este laboratório, reduz fortemente o isolamento em relação à
VM Linux do Docker Desktop. Não são montadas pastas do Mac nem o socket Docker.
Se `tp3-linux` já existir, verifique sua origem com `docker ps -a` antes de
removê-lo ou escolha outro nome e adapte os comandos.

Para retornar ao terminal do Mac, digite `exit`. O container continua ativo;
para entrar novamente, execute `docker exec -it tp3-linux bash`.

## Encerrar o ambiente

No terminal do Mac execute:

```bash
docker stop tp3-linux
docker rm tp3-linux
```

A remoção apaga o estado do container.
