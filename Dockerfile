FROM us.icr.io/appops-devops/jboss-eap-7/eap73-openjdk11-openshift-rhel8:latest
COPY --chown=1001:0  daytrader/daytrader-ee7/target/*.*ar /opt/eap/standalone/deployments/
COPY --chown=1001:0  config/* /opt/eap/standalone/configuration/
COPY --chown=1001:0 certificates/* /opt/eap/standalone/configuration/

COPY --chown=1001:0  lib/* /opt/eap/standalone/deployments/
COPY --chown=1001:0  modules/ $JBOSS_HOME/modules/

ENV DISABLE_EMBEDDED_JMS_BROKER=true
#COPY --chown=1001:0  jar/ $JBOSS_HOME/bin/

USER root
RUN chown -R jboss:root $JBOSS_HOME && chmod -R ug+rwX $JBOSS_HOME
USER jboss
CMD $JBOSS_HOME/bin/openshift-launch.sh