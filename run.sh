#!/bin/bash
sudo docker build -t hacktheboxbot .
sudo docker run --env-file /opt/HackTheBoxBot/.env --name hacktheboxbot -d hacktheboxbot