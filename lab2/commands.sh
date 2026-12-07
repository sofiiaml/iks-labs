#!/bin/bash
sudo apt update && sudo apt install -y docker.io
sudo systemctl enable --now docker
sudo usermod -aG docker $USER
docker run hello-world
docker run -d -p 8080:80 --name my-nginx nginx
docker ps
docker stop my-nginx && docker rm my-nginx
