# Setup

Install [docker](https://docs.docker.com/engine/install/ubuntu/)

Install [docker-compose](https://docs.docker.com/compose/install/)

```bash
mkdir ${PROJECT_DIR}
cd ${PROJECT_DIR}

sudo apt update -y
sudo apt install -y git make

git clone http://185.208.77.246/logstash/logstash.git .
# git checkout develop

make init
nano .env
nano variables.env
```

# Run
```bash
make start
make logs
```

Extra commands
```bash
make
make start
make down
make restart
make update
make build
make logs
```
