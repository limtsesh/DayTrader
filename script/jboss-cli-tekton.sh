#!/bin/bash

if [ "YES" = "YES" ]; then
 ./jboss-cli.sh -c --command="module add --name=org.postgresql --resources=/workspace/output/lib/postgresql-9.4-1206-jdbc41.jar --dependencies=javax.api,javax.transaction.api"
  echo '... TEST0:'
 ./jboss-cli.sh -c --commands="/subsystem=datasources/jdbc-driver=postgresql:add(driver-name=postgresql,driver-module-name=org.postgresql,driver-xa-datasource-class-name=org.postgresql.xa.PGXADataSource)"
  echo '... TEST1: '        
 ./jboss-cli.sh -c --commands="/subsystem=datasources/data-source=trader:add(enabled="true",jndi-name="java:/jdbc/TradeDataSource",jta="false",use-ccm="false",use-java-context="true",connection-url="jdbc:postgresql://traderdb:5432/traderdb",driver-class="org.postgresql.Driver",driver-name="postgresql",user-name=db2inst1,password=db2inst1)"
  echo '... TEST2: '  	          
fi	          


 
if [[ "YES" = "YES" && "7.3" = "7.3" ]]; then	
echo '... TEST JMS 7.3 STARTS: ' 

./jboss-cli.sh -c --commands="/subsystem=messaging-activemq:remove"		   
./jboss-cli.sh -c --commands="/subsystem=jgroups/stack=tcp/protocol=kubernetes.KUBE_PING:remove"
./jboss-cli.sh -c --commands="/subsystem=jgroups/stack=udp/protocol=kubernetes.KUBE_PING:remove"
	 	 
./jboss-cli.sh -c --commands="/subsystem=ejb3:write-attribute(name="default-resource-adapter-name", value=activemq-rar.rar)"		 
./jboss-cli.sh -c --commands="/system-property=javax.net.ssl.trustStore:add(value=/opt/eap/modules/client.ts)"
./jboss-cli.sh -c --commands="/system-property=javax.net.ssl.trustStorePassword:add(value=password)"
./jboss-cli.sh -c --commands="/subsystem=resource-adapters/resource-adapter=activemq-rar.rar:add(archive=activemq-rar.rar, transaction-support=XATransaction)"

./jboss-cli.sh -c --commands="/subsystem=ee/service=default-bindings:undefine-attribute(name="jms-connection-factory")"
./jboss-cli.sh -c --commands="/subsystem=messaging-activemq:add"
./jboss-cli.sh -c --commands="/socket-binding-group=standard-sockets/socket-binding=messaging:remove"
./jboss-cli.sh -c --commands="/socket-binding-group=standard-sockets/socket-binding=messaging-throughput:remove"

./jboss-cli.sh -c --commands="/subsystem=resource-adapters/resource-adapter=activemq-rar.rar/config-properties=UserName:add(value=admin)"
./jboss-cli.sh -c --commands="/subsystem=resource-adapters/resource-adapter=activemq-rar.rar/config-properties=Password:add(value=admin)"
./jboss-cli.sh -c --commands="/subsystem=resource-adapters/resource-adapter=activemq-rar.rar/config-properties=ServerUrl:add(value=\"ssl://ex-aao-ssl-route-swarnapravamohanty.hmc-nimo-1614879618-f72ef11f3ab089a8c677044eb28292cd-0000.sjc03.containers.appdomain.cloud:443?verifyHostName=false\")"
./jboss-cli.sh -c --commands="/subsystem=resource-adapters/resource-adapter=activemq-rar.rar/connection-definitions=\"jms/QueueConnectionFactory\":add(class-name=\"org.apache.activemq.ra.ActiveMQManagedConnectionFactory\", jndi-name=\"java:/jms/QueueConnectionFactory\", enabled=true, tracking=false)"
./jboss-cli.sh -c --commands="/subsystem=resource-adapters/resource-adapter=activemq-rar.rar/connection-definitions=\"jms/TopicConnectionFactory\":add(class-name=\"org.apache.activemq.ra.ActiveMQManagedConnectionFactory\", jndi-name=\"java:/jms/TopicConnectionFactory\", enabled=true, tracking=false)"
./jboss-cli.sh -c --commands="/subsystem=resource-adapters/resource-adapter=activemq-rar.rar/admin-objects=TradeBrokerQueue:add(class-name=org.apache.activemq.command.ActiveMQQueue, jndi-name=java:/jms/TradeBrokerQueue, use-java-context=true)"
./jboss-cli.sh -c --commands="/subsystem=resource-adapters/resource-adapter=activemq-rar.rar/admin-objects=TradeStreamerTopic:add(class-name=org.apache.activemq.command.ActiveMQTopic, jndi-name=java:/jms/TradeStreamerTopic, use-java-context=true)"
./jboss-cli.sh -c --commands="/subsystem=resource-adapters/resource-adapter=activemq-rar.rar/admin-objects=TradeBrokerQueue/config-properties=PhysicalName:add(value=jms/TradeBrokerQueue)"
./jboss-cli.sh -c --commands="/subsystem=resource-adapters/resource-adapter=activemq-rar.rar/admin-objects=TradeStreamerTopic/config-properties=PhysicalName:add(value=jms/TradeStreamerTopic)"
fi		  


if [[ "YES" = "YES" && "7.3" = "7.2" ]]; then	
echo '... TEST JMS 7.2 STARTS: ' 
 ./jboss-cli.sh -c --commands="jms-queue add --queue-address=TradeBrokerQueue --entries=java:/jms/TradeBrokerQueue"		  		  
 ./jboss-cli.sh -c --commands="jms-topic add --topic-address=TradeStreamerTopic --entries=java:/jms/TradeStreamerTopic"		  		  
 ./jboss-cli.sh -c --commands="connection-factory add --name=InVmQueueConnectionFactory --entries=java:/jms/QueueConnectionFactory --connectors=in-vm"		  		 
 ./jboss-cli.sh -c --commands="connection-factory add --name=InVmTopicConnectionFactory --entries=java:/jms/TopicConnectionFactory --connectors=in-vm"
 echo '... TEST JMS 7.2 ENDS: ' 
 
fi

if [ "YES" = "YES" ]; then
 ./jboss-cli.sh -c --file=commands.txt
 echo '... SSL config Ends '
fi
