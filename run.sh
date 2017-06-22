#!/bin/bash

# Ask for the user password
# Script only works if sudo caches the password for a few minutes
sudo true

if [ -e "/etc/init.d/glassfish" ]; then
	echo "Parando/desativando servico local : glassfish"
	sudo service glassfish stop;
	sudo update-rc.d glassfish disable;
fi

if [ -e "/etc/init.d/postgresql" ]; then
	echo "Parando/desativando servico local : postgresql"
	sudo service postgresql stop;
	sudo update-rc.d postgresql disable;
fi

if [ -e "/etc/init.d/mongodb" ]; then
	echo "Parando/desativando servico local : mongodb"
	sudo service mongodb stop;
	sudo update-rc.d mongodb disable;
fi

# Install kernel extra's to enable docker aufs support
sudo -v apt-get -y install linux-image-extra-$(uname -r)

# Add Docker PPA and install latest version
# sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com:80 --recv-keys 36A1D7869245C8950F966E92D8576A8BA88D21E9
# sudo sh -c "echo deb https://get.docker.io/ubuntu docker main > /etc/apt/sources.list.d/docker.list"
# sudo apt-get update
# sudo apt-get install lxc-docker -y

# removing old docker 
sudo -v apt-gsudo -v move docker* -y  
sudo -v apt-get autoremove -y
sudo -v apt-get autoclean -y

# install git
sudo -v apt-get install git curl wget -y

# Alternatively you can use the official docker install script
wget -qO- https://get.docker.com/ | sudo -v sh

# Install docker-compose
COMPOSE_VERSION=`git ls-remote https://github.com/docker/compose | grep refs/tags | grep -oP "[0-9]+\.[0-9][0-9]+\.[0-9]+$" | tail -n 1`
sudo -v sh -c "curl -L https://github.com/docker/compose/releases/download/${COMPOSE_VERSION}/docker-compose-`uname -s`-`uname -m` > /usr/local/bin/docker-compose"
sudo -v chmod +x /usr/local/bin/docker-compose
sudo -v sh -c "curl -L https://raw.githubusercontent.com/docker/compose/${COMPOSE_VERSION}/contrib/completion/bash/docker-compose > /etc/bash_completion.d/docker-compose"

# Install docker-cleanup command
cd /tmp
sudo -v git clone https://gist.github.com/76b450a0c986e576e98b.git
cd 76b450a0c986e576e98b
sudo -v git fetch && git pull
sudo -v mv docker-cleanup /usr/local/bin/docker-cleanup
sudo -v chmod +x /usr/local/bin/docker-cleanup

# Install ctop
sudo -v wget https://github.com/bcicen/ctop/releases/download/v0.5/ctop-0.5-linux-amd64 -O /usr/local/bin/ctop
sudo -v chmod +x /usr/local/bin/ctop		
	
# git clone sgv-docker repo
sudo -v mkdir -p /java
sudo -v git clone https://bitbucket.org/aloingressos/sgv-docker.git /java/sgv-docker
cd /java/sgv-docker
sudo -v git reset --hard && sudo git fetch && sudo git pull

sudo -v docker-cleanup
sudo -v docker container prune --force
sudo -v docker container rm tomcat -f
sudo -v docker container rm postgres -f	
sudo -v docker-compose build --no-cache
sudo -v docker-compose down
sudo -v docker-compose up -d
sudo -v ./updateMongo.sh
sudo -v ./updateSgv.sh
sudo -v ./updateStatic.sh
sudo -v ./updateValidator.sh

