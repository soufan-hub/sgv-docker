#!/bin/bash

# Ask for the user password
# Script only works if sudo caches the password for a few minutes
sudo su -

if [ -e "/etc/init.d/glassfish" ]; then
	echo "Parando/desativando servico local : glassfish"
	service glassfish stop;
	update-rc.d glassfish disable;
fi

if [ -e "/etc/init.d/postgresql" ]; then
	echo "Parando/desativando servico local : postgresql"
	service postgresql stop;
	update-rc.d postgresql disable;
fi

if [ -e "/etc/init.d/mongodb" ]; then
	echo "Parando/desativando servico local : mongodb"
	service mongodb stop;
	update-rc.d mongodb disable;
fi

# Install kernel extra's to enable docker aufs support
apt-get -y install linux-image-extra-$(uname -r)

# Add Docker PPA and install latest version
# sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com:80 --recv-keys 36A1D7869245C8950F966E92D8576A8BA88D21E9
# sudo sh -c "echo deb https://get.docker.io/ubuntu docker main > /etc/apt/sources.list.d/docker.list"
# sudo apt-get update
# sudo apt-get install lxc-docker -y

# removing old docker 
apt-get remove docker* -y  
apt-get autoremove -y
apt-get autoclean -y

# install git
apt-get install git curl wget -y

# Alternatively you can use the official docker install script
wget -qO- https://get.docker.com/ | sh

# Install docker-compose
COMPOSE_VERSION=`git ls-remote https://github.com/docker/compose | grep refs/tags | grep -oP "[0-9]+\.[0-9][0-9]+\.[0-9]+$" | tail -n 1`
sh -c "curl -L https://github.com/docker/compose/releases/download/${COMPOSE_VERSION}/docker-compose-`uname -s`-`uname -m` > /usr/local/bin/docker-compose"
chmod +x /usr/local/bin/docker-compose
sh -c "curl -L https://raw.githubusercontent.com/docker/compose/${COMPOSE_VERSION}/contrib/completion/bash/docker-compose > /etc/bash_completion.d/docker-compose"

# Install docker-cleanup command
cd /tmp
git clone https://gist.github.com/76b450a0c986e576e98b.git
cd 76b450a0c986e576e98b
git fetch && git pull
mv docker-cleanup /usr/local/bin/docker-cleanup
chmod +x /usr/local/bin/docker-cleanup

# Install ctop
wget https://github.com/bcicen/ctop/releases/download/v0.5/ctop-0.5-linux-amd64 -O /usr/local/bin/ctop
chmod +x /usr/local/bin/ctop		
	
# git clone sgv-docker repo
mkdir -p /java
git clone https://bitbucket.org/aloingressos/sgv-docker.git /java/sgv-docker
cd /java/sgv-docker
git reset --hard && git fetch && git pull

docker-cleanup
docker container prune --force
docker container rm tomcat -f
docker container rm postgres -f	
docker-compose build --no-cache
docker-compose down
docker-compose up -d
./updateMongo.sh
./updateSgv.sh
./updateStatic.sh
./updateValidator.sh

exit
