FROM us.icr.io/appops-devops/jboss-eap-7/eap73-openjdk11-openshift-rhel8:latest
COPY jboss-cli-cmds.sh ../../opt/eap/bin/
#RUN chmod 777 ../../opt/eap/bin/jboss-cli-cmds.sh
COPY output.log ../../opt/eap/bin/
ENV DISABLE_EMBEDDED_JMS_BROKER=TRUE
#RUN /bin/sh -c '$JBOSS_HOME/bin/openshift-launch.sh &' && \
             
#RUN chmod 777 ../../output.txt
#CMD ["nohup ../../opt/eap/bin/openshift-launch.sh 2>&1 > output.log &"]