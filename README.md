*This project has been created as part of the 42 curriculum by yookyeoc.*

## Description
its goal : Understanding the system administration by using Docker.<br>
overview : Virtualizing several Docker images, creating them in my new personal VM.

#### Virtual Machine vs Docker
Docker : is a virtualization solution to package and execute applications and their dependencies in containers.<br>

Docker container : is an isolated environment that contains all the components of an application, including an operating system, runtime environment, libraries and configurations.<br>

--> This can be executed on any system with Docker, without depending on the underlying infrastructure.<br>

VM : is a software emulation of physical coputer platforms. You can run several OS and applications on a single physical host.<br>

Common point : both support the version management of images -> simplify the development process, and ensures the consistent deployment of apps.<br>

Differences : 
<br>Security : Docker containers share a kerner with the host OS,(risk to corrupt the entire host by one messed up container) vs while VMs run on their own OS, more isolated(more secure) 
<br>Resources : Docker containers share resources with the host OS, more efficient use of hardware vs VM has its own resources with precise resource management<br>
 Performance : Docker containers -> shorter startup time ! vs while VM.. overhead(def : the kerner doesn't even know its running on a VM, but the kerner has to go through another layer to get to hardware its a bit slower) and slow startup..<br> 
 Portability : Docker containers can easily be moved between different environments, only if the target desktop has Docker vs VM images contain an entire OS and not just a single app, so moving VM between different hypervisors(virtualization software that enables the creation and management of virtual machines, which makes virtualization possible by translating requests between physical and virtual resources)

#### Secrets vs Environment Variables
Screts(for example pw, ssh keys, SSL(TLS)Certificates - SSL is a communication protocol that established secure communication between clients and servers - are credentials used to provide access to privileged accounts, apps, and services.) <br>
When you define the docker-compose.yml file, you need to add specific fields that will be used to create and mount the secrets in the container services. <br> <br>
Environment Variables are .env + a variable used in docker-compose
passing the value to the container as string.<br>
--> easy to use, access from anywhere can be seen on log ---> lack of security<br>
Docker Secrets are passing pw as a file, so from the exterior side we can't see it directly ---> more secure<br>
so DB pw to secrets and port to .env kind of !

#### Docker Network vs Host Network
Docker Network(which is Docker's default way) : containers connection inside between them. Which has its own IP(Network Space) Containers can network by name<br>
-> isolation makes sercurity, outside approch needs a port<br>
Host Network : container uses Host PC Network directly, IP and port sharing<br>
-> no isolation, no port mapping needed, less security !<br>
--> for this Inception we use Docker Network not Host Network !<br>
Why containers can networking by names ? cuz Docker makes automatically inside DNS server. name and IP mapping directly.<br>

#### Docker Volumes vs Bind Mounts
Volume = Docker managing space to save<br>
-> Docker Manages it, SAFE, keeps data even tho container is deleted, no need to manage the path<br>
Bind Mounts = Connect my PC folder directly (. folder connects to container's inside)<br>
-> Can see files that i have directly, direct result, at the same time dependancy on the environment, path management needed<br>
If you should keep and need to the data be secure -> Volume, sth like web file which needs direct result check, Bind Mount


## Instructions

## Resources
Docker vs VM https://www.ionos.com/digitalguide/server/know-how/docker-vs-virtual-machines/<br>
Hypervisor https://www.vmware.com/topics/hypervisor<br>
Docker secret https://www.sysdig.com/learn-cloud-native/what-are-docker-secrets
Secrets vs Environment variables https://forums.docker.com/t/understanding-security-implications-of-secrets-vs-env-vars-in-docker-compose/145903 <br>

#### how ai was used
To find proper commands for debug, and to find cli commands to tests<br>

#### usage examples
start all services: do make on your terminal<br>
or docker compose up -d --build<br>
to stop all services: make down<br>
docker compose down <br>
stop and remove volumes : docker compose down -v<br>
Website : https://yookyeoc.42.fr/ <br>
WordPress admin panel: https://yookyeoc.42.fr/wp-admin/<br>

#### feature list 
: NGINX as the HTTPS web server and reverse proxy<br>
WordPress running on PHP-FPM<br>
MariaDB as the database server<br>
Persistent storage on Docker volumes<br>
Secure credential management using Docker<br>

#### technical choices
NGINX for a lightweight web server with SSL support.<br>
PHP-FPM was separated from NGINX to follow a container-per-service architecture<br>
MariaDB is open source and fully compatible with WordPress.<br>
Docker secrets were used instead of storing passwords directly<br>
Health checks were added to ensure service maintenancy<br>

