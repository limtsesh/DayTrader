------------------------------------------------------------------------------------------------------
#To migrate and deploy with tekton, execute following commands by sufficient privileged service account.
Prerequisite create secrets for git & image registry, add it to service account.
------------------------------------------------------------------------------------------------------
oc login

oc project {{TARGET_NAMESPACE}}

oc apply -f tekton/jboss_pipeline.yaml

tkn pipeline start {{TARGET_REPO}}-tkn-pipeline --serviceaccount=builder -w name=shared-workspace,volumeClaimTemplateFile=tekton/persistent_volume_claim.yaml -p git-url=https://github.ibm.com/{{GIT_ORG}}/{{TARGET_REPO}}.git -p IMAGE=image-registry.openshift-image-registry.svc:5000/{{TARGET_NAMESPACE}}/{{}} -p namespace={{TARGET_NAMESPACE}} -p deployment-name={{DEPLOYMENT_NAME}} -p application-name={{APPLICATION_NAME}}


----------------------------------------------------------
Pre-requisite yamls to be applied in target namespace.
-----------------------------------------------------
kind: Secret
apiVersion: v1
metadata:
  name: gitaccesstoken
  annotations:
    tekton.dev/git-0: 'https://github.ibm.com'
data:
  username: {{GIT_USER}}
  password: {{GIT_TOKEN}}
type: kubernetes.io/basic-auth
---
kind: Secret
apiVersion: v1
metadata:
  name: imagepushsecret
  annotations:
    tekton.dev/docker-0: us.icr.io # Described below
data:
  username: iamapikey
  password: {{REGISTRY_TOKEN}}
type: kubernetes.io/basic-auth
---
apiVersion: v1
kind: ServiceAccount
metadata:
  name: tekton-sa
secrets:
  - name: gitaccesstoken
  - name: all-icr-io
imagePullSecrets:
  - name: all-icr-io
---
oc adm policy add-cluster-role-to-user admin system:serviceaccount:{{TARGET_NAMESPACE}}:builder
---
all-icr-io secret to be created in target namespace!!
---  