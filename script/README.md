# To Generate the jboss configuraitons execute the following commands

## Prerequisite

Docker available locally

## Steps

Download/Clone this repo locally

Go inside /script folder and run following commands
1. Login to icr registry to get JBOSS image

```
docker login -u `{API_KEY}` -p {PASSWORD} us.icr.io
```
2. Do a docker build 

```
docker build -t jbossconfig:3.0 .
```
3. Do a docker run

```
docker run --name="jbossconfig03" -p  9990:9990 jbossconfig:3.0
```
4. Execute 

```
docker exec -it 73eb41096221 /bin/bash

```
note : 73eb41096221 is container id. To get it run "docker ps" command and get the container id for your image
   

After this generated image should have the updated configurations.

To export the configuraiton from image/container you can use the below command. it will export the relavant configuration file to current directory.

```
docker cp 73eb41096221:../../opt/eap/standalone/configuration/standalone-openshift.xml .
```