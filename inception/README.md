*This project has been created as part of the 42 curriculum by radib.*

# Inception

## Description
The goal of the project is to run 3 containers in a docker.


Mariadb
Wordpress
Nginx

Mariadb is a free and open source database.
Wordpress is a free and open source program that creates and manages websites
Ngnix is a free and open source web server.

## Instructions
Prerequisites, /etc/hosts line, creating .env and secrets, make.

## Project description
### Use of Docker and sources included
in srcs/ there are all the requirments for the projects. 
There is one the docker-compose.yml its a file that docker will read in wich there are instructions on how to run the multiple containers in your docker.
and there is one Dockerfile per service it says what each container will do.
### Design choices
I decided to use Healthchecks instead of just pinging untill I get an answer from an other service because I heard its the cleaner way of checking if a container is up and running. Secrets are used to store all the passwords because its safer that way. 
### Virtual Machines vs Docker
Virtual Machines are safer because they virtualise everything but this is what makes them slower than a docker that will just use the machine's core.
### Secrets vs Environment Variables
Secrets are the things you really don't want out there so you put I put them in secret to keep it safe meanwhile Environement Variables are less critical.
### Docker Network vs Host Network
Docker network is isolated per container so you can use the ports you want without it afecting the ports on the machine while if you use host network you have to be carefull to use ports that are unused so portability is harder.
### Docker Volumes vs Bind Mounts
Both are persistant data but docker volume is managed by the docker daemon while bind mount is just a path on the host OS
## Resources
Docker, Compose, NGINX, MariaDB, WordPress, WP-CLI documentation links.
The Goat Vicode.
### Use of AI
Which tool, for which tasks, on which files, and how you verified it.