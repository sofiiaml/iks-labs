sudo apt update && sudo apt install -y docker.io
sudo systemctl enable --now docker
sudo chmod 666 /var/run/docker.sock
docker run hello-world
docker run -d -p 8080:80 --name my-nginx nginx
docker ps
curl http://localhost:8080
docker stop my-nginx && docker rm my-nginx
