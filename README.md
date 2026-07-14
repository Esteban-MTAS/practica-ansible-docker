# Practica Ansible con Docker

Esta practica crea 5 servidores Ubuntu con Docker y usa Ansible para automatizar su configuracion.

## Archivos principales

- `Dockerfile`: imagen Ubuntu con OpenSSH Server, usuario `ansible`, password `ansible` y sudo sin password.
- `docker-compose.yml`: crea los servicios `servidor1` a `servidor5` usando la imagen anterior.
- `inventario.ini`: inventario de Ansible con host, puerto, usuario y clave de cada servidor.
- `ansible.cfg`: configuracion de Ansible para usar el inventario e ignorar advertencias de SSH.
- `site.yml`: playbook principal que importa todos los playbooks.
- `playbooks/01-configurar-servidores.yml`: actualiza APT, actualiza paquetes, crea usuario `itla`, carpeta `app` y archivo `hola.txt`.
- `playbooks/02-instalar-aplicaciones.yml`: instala `cowsay` y `htop`.

## Requisitos

- Docker Desktop instalado y corriendo.
- WSL con Ubuntu instalado.
- Ansible y `sshpass` instalados dentro de WSL:

```bash
sudo apt update
sudo apt install -y ansible sshpass
```

## Ejecucion

Desde PowerShell, en la carpeta del proyecto:

```powershell
docker compose up -d
```

Desde WSL:

```bash
cd "/mnt/c/Users/mataj/Desktop/ITLA/CUATRI NUMERO 6/ELECTIVA 2/practica-ansible-docker"
ANSIBLE_CONFIG=./ansible.cfg ansible -m ping servidores
ANSIBLE_CONFIG=./ansible.cfg ansible-playbook site.yml
```

> Nota: al ejecutar desde `/mnt/c`, se usa `ANSIBLE_CONFIG=./ansible.cfg` para que Ansible cargue la configuracion aunque el directorio venga desde Windows.

## Verificacion

```bash
ANSIBLE_CONFIG=./ansible.cfg ansible servidores -a "cat /home/itla/app/hola.txt"
ANSIBLE_CONFIG=./ansible.cfg ansible servidores -a "dpkg -s cowsay htop"
```

Para apagar los servidores:

```powershell
docker compose down
```
