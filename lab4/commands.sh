#!/bin/bash
# Лабораторна робота № 4: Networking in Docker

# 1. Ознайомлення з мережами Docker
docker network ls
docker network inspect bridge

# 2. Створення власної мережі
docker network create myapp-net
docker network ls

# 3. Запуск власного Flask-додатку та бази даних MySQL у мережі myapp-net
docker run -d --name flaskapp --network=myapp-net -p 5000:5000 myflaskapp:1.0
docker run -d --name db --network=myapp-net -e MYSQL_ROOT_PASSWORD=1234 mysql:8
docker ps

# 4. Перевірка взаємодії між контейнерами за іменем у мережі myapp-net
docker exec -u 0 flaskapp apt-get update && docker exec -u 0 flaskapp apt-get install -y iputils-ping
docker exec -it flaskapp ping -c 4 db

# 5. Робота з типами мереж host та none
docker stop flaskapp
docker run -d --name flaskapp-host --network=host myflaskapp:1.0
curl http://localhost:5000

docker run -dit --name isolated --network=none alpine sh
docker exec isolated ip a

# 6. Перевірка NAT (DNAT / MASQUERADE) та пробросу портів
docker rm -f flaskapp flaskapp-host isolated db
docker run -d --name flasknat -p 5000:5000 myflaskapp:1.0
docker run -d --name flaskinternal myflaskapp:1.0
docker ps
sudo iptables -t nat -L -n
hostname -I
